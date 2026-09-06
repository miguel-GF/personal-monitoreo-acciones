import 'dart:convert';
import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:intl/intl.dart';

import '../domain/market_data_provider.dart';
import '../domain/models.dart';
import '../domain/portfolio.dart';
import 'database/app_database.dart';
import 'secure_credentials.dart';
import 'seed_instruments.dart';

class SyncOutcome {
  const SyncOutcome({
    required this.updated,
    required this.failures,
    required this.completedAt,
  });

  final int updated;
  final List<String> failures;
  final DateTime completedAt;

  bool get isSuccess => failures.isEmpty;
}

class PortfolioAlertOutcome {
  const PortfolioAlertOutcome({required this.messages, required this.keys});

  final List<String> messages;
  final List<String> keys;
}

class MarketRepository {
  MarketRepository({
    required this.database,
    required this.providers,
    required this.credentials,
    Connectivity? connectivity,
    Clock? appClock,
  }) : _connectivity = connectivity ?? Connectivity(),
       _clock = appClock ?? clock;

  final AppDatabase database;
  final MarketDataRouter providers;
  final SecureCredentials credentials;
  final Connectivity _connectivity;
  final Clock _clock;
  final List<DateTime> _twelveDataCalls = [];

  Stream<List<Instrument>> watchInstruments() => database.watchInstruments();
  Stream<Map<String, Quote>> watchQuotes() => database.watchQuotes();

  Future<void> initialize() => database.seedInstruments(buildSeedInstruments());

  Future<void> setPersonal(Instrument instrument, bool value) async {
    if (value) {
      final personal = await database.getPersonalInstruments();
      if (personal.where((item) => item.id != instrument.id).length >= 5) {
        throw const MarketDataException(
          ProviderErrorKind.unavailable,
          'La lista personal admite hasta cinco acciones.',
        );
      }
    }
    await database.setPersonal(instrument.id, value);
  }

  Future<void> removeInstrument(Instrument instrument) =>
      database.setActive(instrument.id, false);

  Future<void> removePersonal(Instrument instrument) async {
    await database.setPersonal(instrument.id, false);
  }

  Future<void> saveCredential({
    required MarketRegion region,
    required String token,
  }) async {
    final normalized = token.trim();
    if (normalized.isEmpty) {
      if (region == MarketRegion.unitedStates) {
        await credentials.saveTwelveData('');
      } else {
        await credentials.saveDataBursatil('');
      }
      return;
    }
    await providers.providerFor(region).validateCredential(normalized);
    if (region == MarketRegion.unitedStates) {
      await credentials.saveTwelveData(normalized);
    } else {
      await credentials.saveDataBursatil(normalized);
    }
  }

  Future<List<SymbolMatch>> search(String query, MarketRegion region) async {
    final token = await _tokenFor(region);
    if (token == null) {
      throw MarketDataException(
        ProviderErrorKind.invalidCredentials,
        region == MarketRegion.unitedStates
            ? 'Configura primero el token de Twelve Data.'
            : 'Configura primero el token de DataBursatil.',
      );
    }
    await _ensureConnected();
    if (region == MarketRegion.unitedStates) {
      await _consumeTwelveData(1);
    } else {
      await _consumeDataBursatil(5);
    }
    return providers.providerFor(region).searchSymbols(query, token);
  }

  Future<Instrument> addInstrument(SymbolMatch match) async {
    final active = await database.getActiveInstruments();
    final id = _instrumentId(match);
    final existing = await database.getInstrument(id);
    if (existing?.isActive == true) return existing!;
    if (active.length >= 50) {
      throw const MarketDataException(
        ProviderErrorKind.unavailable,
        'El universo admite hasta 50 acciones activas.',
      );
    }
    if (existing != null) {
      await database.setActive(existing.id, true);
      return existing.copyWith(isActive: true);
    }
    final instrument = _instrumentFromMatch(match, isActive: true);
    await database.upsertInstrument(instrument);
    return instrument;
  }

  Future<Instrument> addPersonalInstrument(SymbolMatch match) async {
    final id = _instrumentId(match);
    final existing = await database.getInstrument(id);
    if (existing?.isPersonal == true) return existing!;
    final personal = await database.getPersonalInstruments();
    if (personal.length >= 5) {
      throw const MarketDataException(
        ProviderErrorKind.unavailable,
        'La lista personal admite hasta cinco acciones.',
      );
    }
    if (existing != null) {
      await database.setPersonal(existing.id, true);
      return existing.copyWith(isPersonal: true);
    }
    final tracked = await database.getTrackedInstruments();
    final instrument = _instrumentFromMatch(
      match,
      isActive: false,
      sortOrder: tracked.length,
    );
    await database.upsertInstrument(instrument);
    return instrument;
  }

  Future<void> refreshInstrumentHistory(Instrument instrument) async {
    await _ensureConnected();
    final token = await _tokenFor(instrument.region);
    if (token == null) {
      throw MarketDataException(
        ProviderErrorKind.invalidCredentials,
        instrument.region == MarketRegion.unitedStates
            ? 'Configura primero el token de Twelve Data.'
            : 'Configura primero el token de DataBursatil.',
      );
    }
    await _refreshDailyForInstrument(instrument, token);
  }

  Future<void> savePortfolioTransaction(
    PortfolioTransaction transaction,
  ) async {
    final instrument = await database.getInstrument(transaction.instrumentId);
    if (instrument == null) {
      throw const MarketDataException(
        ProviderErrorKind.invalidSymbol,
        'La accion de este movimiento ya no existe.',
      );
    }
    _validateTransactionValues(transaction, instrument);

    final all = await database.getPortfolioTransactions();
    final previous = all.where((item) => item.id == transaction.id).firstOrNull;
    final affectedIds = {
      transaction.instrumentId,
      if (previous != null) previous.instrumentId,
    };
    for (final instrumentId in affectedIds) {
      final related = all
          .where(
            (item) =>
                item.id != transaction.id && item.instrumentId == instrumentId,
          )
          .toList();
      if (instrumentId == transaction.instrumentId) related.add(transaction);
      final relatedInstrument = instrumentId == instrument.id
          ? instrument
          : await database.getInstrument(instrumentId);
      if (relatedInstrument == null) continue;
      try {
        PortfolioCalculator.summarize(
          instrument: relatedInstrument,
          transactions: related,
        );
      } on StateError catch (error) {
        throw MarketDataException(ProviderErrorKind.unavailable, error.message);
      }
    }

    await database.upsertPortfolioTransaction(transaction);
    for (final instrumentId in affectedIds) {
      await _removeAlertIfPositionClosed(instrumentId);
    }
  }

  Future<void> deletePortfolioTransaction(String id) async {
    final all = await database.getPortfolioTransactions();
    final transaction = all.where((item) => item.id == id).firstOrNull;
    if (transaction == null) return;
    final instrument = await database.getInstrument(transaction.instrumentId);
    if (instrument == null) return;
    final remaining = all
        .where((item) => item.id != id && item.instrumentId == instrument.id)
        .toList();
    try {
      PortfolioCalculator.summarize(
        instrument: instrument,
        transactions: remaining,
      );
    } on StateError catch (error) {
      throw MarketDataException(ProviderErrorKind.unavailable, error.message);
    }
    await database.deletePortfolioTransaction(id);
    await _removeAlertIfPositionClosed(instrument.id);
  }

  Future<void> savePositionAlertSettings(PositionAlertSettings settings) async {
    final instrument = await database.getInstrument(settings.instrumentId);
    if (instrument == null) {
      throw const MarketDataException(
        ProviderErrorKind.invalidSymbol,
        'La accion de esta alerta ya no existe.',
      );
    }
    _validatePrice(settings.targetPrice, 'El precio objetivo no es valido.');
    _validatePrice(
      settings.invalidationPrice,
      'El nivel de invalidacion no es valido.',
    );
    if (settings.targetPrice == null && settings.invalidationPrice == null) {
      await database.deletePositionAlertSettings(settings.instrumentId);
      return;
    }
    final position = PortfolioCalculator.summarize(
      instrument: instrument,
      transactions: await database.getPortfolioTransactions(
        instrumentId: instrument.id,
      ),
    );
    if (!position.isOpen) {
      throw const MarketDataException(
        ProviderErrorKind.unavailable,
        'Configura la alerta después de registrar una posición abierta.',
      );
    }
    if (settings.targetPrice != null && settings.invalidationPrice != null) {
      if (settings.targetPrice! <= settings.invalidationPrice!) {
        throw const MarketDataException(
          ProviderErrorKind.unavailable,
          'El precio objetivo debe ser mayor que el nivel de invalidacion.',
        );
      }
    }
    await database.upsertPositionAlertSettings(settings);
  }

  Future<PortfolioAlertOutcome> evaluatePortfolioAlerts() async {
    final settings = await database.watchPositionAlertSettings().first;
    if (settings.isEmpty) {
      return const PortfolioAlertOutcome(messages: [], keys: []);
    }
    final instruments = {
      for (final instrument in await database.getAllInstruments())
        instrument.id: instrument,
    };
    final transactions = await database.getPortfolioTransactions();
    final quotes = await database.watchQuotes().first;
    final byInstrument = <String, List<PortfolioTransaction>>{};
    for (final transaction in transactions) {
      byInstrument
          .putIfAbsent(transaction.instrumentId, () => [])
          .add(transaction);
    }

    final session = DateFormat('yyyy-MM-dd').format(_clock.now().toUtc());
    final messages = <String>[];
    final keys = <String>[];
    for (final entry in settings.entries) {
      final instrument = instruments[entry.key];
      if (instrument == null) continue;
      final quote = quotes[instrument.id];
      if (quote == null) continue;
      final position = PortfolioCalculator.summarize(
        instrument: instrument,
        transactions: byInstrument[instrument.id] ?? const [],
        quote: quote,
      );
      if (!position.isOpen) continue;
      final alert = entry.value;
      if (alert.targetPrice != null && quote.price >= alert.targetPrice!) {
        final key =
            '${instrument.id}:portfolio_target:${alert.targetPrice}:$session';
        final inserted = await database.insertAlertIfNew(
          dedupeKey: key,
          instrumentId: instrument.id,
          type: 'portfolio_target',
          message:
              '${instrument.symbol} alcanzo tu precio objetivo configurado (${alert.targetPrice!.toStringAsFixed(2)} ${instrument.currency}).',
        );
        if (inserted) {
          keys.add(key);
          messages.add(
            '${instrument.symbol} alcanzo tu precio objetivo configurado.',
          );
        }
      }
      if (alert.invalidationPrice != null &&
          quote.price <= alert.invalidationPrice!) {
        final key =
            '${instrument.id}:portfolio_invalidation:${alert.invalidationPrice}:$session';
        final inserted = await database.insertAlertIfNew(
          dedupeKey: key,
          instrumentId: instrument.id,
          type: 'portfolio_invalidation',
          message:
              '${instrument.symbol} alcanzo tu nivel de invalidacion configurado (${alert.invalidationPrice!.toStringAsFixed(2)} ${instrument.currency}).',
        );
        if (inserted) {
          keys.add(key);
          messages.add(
            '${instrument.symbol} alcanzo tu nivel de invalidacion configurado.',
          );
        }
      }
    }
    return PortfolioAlertOutcome(messages: messages, keys: keys);
  }

  Future<Set<String>> openPositionIds() async {
    final instruments = {
      for (final instrument in await database.getAllInstruments())
        instrument.id: instrument,
    };
    final grouped = <String, List<PortfolioTransaction>>{};
    for (final transaction in await database.getPortfolioTransactions()) {
      grouped.putIfAbsent(transaction.instrumentId, () => []).add(transaction);
    }
    final open = <String>{};
    for (final entry in grouped.entries) {
      final instrument = instruments[entry.key];
      if (instrument == null) continue;
      try {
        if (PortfolioCalculator.summarize(
          instrument: instrument,
          transactions: entry.value,
        ).isOpen) {
          open.add(entry.key);
        }
      } on StateError {
        // Invalid histories are rejected when saved and ignored defensively here.
      }
    }
    return open;
  }

  Future<void> _removeAlertIfPositionClosed(String instrumentId) async {
    final instrument = await database.getInstrument(instrumentId);
    if (instrument == null) return;
    final position = PortfolioCalculator.summarize(
      instrument: instrument,
      transactions: await database.getPortfolioTransactions(
        instrumentId: instrumentId,
      ),
    );
    if (!position.isOpen) {
      await database.deletePositionAlertSettings(instrumentId);
    }
  }

  Future<String> exportPersonalBackup() async {
    final instruments = await database.getAllInstruments();
    final transactions = await database.getPortfolioTransactions();
    final alerts = await database.watchPositionAlertSettings().first;
    final payload = <String, dynamic>{
      'version': 1,
      'exported_at': _clock.now().toUtc().toIso8601String(),
      'instruments': instruments.map(_instrumentJson).toList(),
      'transactions': transactions.map(_transactionJson).toList(),
      'alerts': alerts.values.map(_alertJson).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  Future<void> importPersonalBackup(String source) async {
    final decoded = jsonDecode(source);
    if (decoded is! Map) {
      throw const MarketDataException(
        ProviderErrorKind.malformedResponse,
        'El respaldo no tiene un formato valido.',
      );
    }
    if (decoded['version'] != 1) {
      throw const MarketDataException(
        ProviderErrorKind.malformedResponse,
        'La version del respaldo no es compatible.',
      );
    }
    final importedInstruments = _parseBackupInstruments(decoded['instruments']);
    final importedTransactions = _parseBackupTransactions(
      decoded['transactions'],
    );
    final importedAlerts = _parseBackupAlerts(decoded['alerts']);
    final instruments = {
      for (final instrument in await database.getAllInstruments())
        instrument.id: instrument,
      for (final instrument in importedInstruments) instrument.id: instrument,
    };
    final byInstrument = <String, List<PortfolioTransaction>>{};
    for (final transaction in importedTransactions) {
      final instrument = instruments[transaction.instrumentId];
      if (instrument == null) {
        throw const MarketDataException(
          ProviderErrorKind.invalidSymbol,
          'El respaldo contiene una accion que no existe.',
        );
      }
      _validateTransactionValues(transaction, instrument);
      byInstrument
          .putIfAbsent(transaction.instrumentId, () => [])
          .add(transaction);
    }
    for (final entry in byInstrument.entries) {
      final instrument = instruments[entry.key]!;
      try {
        PortfolioCalculator.summarize(
          instrument: instrument,
          transactions: entry.value,
        );
      } on StateError catch (error) {
        throw MarketDataException(
          ProviderErrorKind.malformedResponse,
          error.message,
        );
      }
    }
    for (final alert in importedAlerts) {
      if (!instruments.containsKey(alert.instrumentId)) {
        throw const MarketDataException(
          ProviderErrorKind.invalidSymbol,
          'El respaldo contiene una alerta de una accion que no existe.',
        );
      }
      try {
        final position = PortfolioCalculator.summarize(
          instrument: instruments[alert.instrumentId]!,
          transactions: byInstrument[alert.instrumentId] ?? const [],
        );
        if (!position.isOpen) {
          throw const MarketDataException(
            ProviderErrorKind.malformedResponse,
            'El respaldo contiene una alerta sin posicion abierta.',
          );
        }
      } on StateError catch (error) {
        throw MarketDataException(
          ProviderErrorKind.malformedResponse,
          error.message,
        );
      }
      _validatePrice(alert.targetPrice, 'El precio objetivo no es valido.');
      _validatePrice(
        alert.invalidationPrice,
        'El nivel de invalidacion no es valido.',
      );
      if (alert.targetPrice != null &&
          alert.invalidationPrice != null &&
          alert.targetPrice! <= alert.invalidationPrice!) {
        throw const MarketDataException(
          ProviderErrorKind.malformedResponse,
          'El respaldo contiene niveles de alerta incompatibles.',
        );
      }
    }
    final transactionIds = <String>{};
    for (final transaction in importedTransactions) {
      if (!transactionIds.add(transaction.id)) {
        throw const MarketDataException(
          ProviderErrorKind.malformedResponse,
          'El respaldo contiene movimientos duplicados.',
        );
      }
    }
    for (final instrument in importedInstruments) {
      await database.upsertInstrument(instrument);
    }
    await database.replacePortfolioData(importedTransactions, importedAlerts);
  }

  void _validateTransactionValues(
    PortfolioTransaction transaction,
    Instrument instrument,
  ) {
    if (!transaction.quantity.isFinite || transaction.quantity <= 0) {
      throw const MarketDataException(
        ProviderErrorKind.unavailable,
        'La cantidad debe ser mayor que cero.',
      );
    }
    if (!transaction.unitPrice.isFinite || transaction.unitPrice <= 0) {
      throw const MarketDataException(
        ProviderErrorKind.unavailable,
        'El precio unitario debe ser mayor que cero.',
      );
    }
    if (!transaction.commission.isFinite || transaction.commission < 0) {
      throw const MarketDataException(
        ProviderErrorKind.unavailable,
        'La comision no puede ser negativa.',
      );
    }
    if (transaction.currency.trim().toUpperCase() !=
        instrument.currency.trim().toUpperCase()) {
      throw MarketDataException(
        ProviderErrorKind.unavailable,
        'La moneda debe ser ${instrument.currency}.',
      );
    }
  }

  void _validatePrice(double? value, String message) {
    if (value != null && (!value.isFinite || value <= 0)) {
      throw MarketDataException(ProviderErrorKind.unavailable, message);
    }
  }

  Map<String, dynamic> _instrumentJson(Instrument instrument) => {
    'id': instrument.id,
    'symbol': instrument.symbol,
    'provider_symbol': instrument.providerSymbol,
    'name': instrument.name,
    'exchange': instrument.exchange,
    'currency': instrument.currency,
    'region': instrument.region.name,
    'is_active': instrument.isActive,
    'is_personal': instrument.isPersonal,
    'sort_order': instrument.sortOrder,
  };

  Map<String, dynamic> _transactionJson(PortfolioTransaction transaction) => {
    'id': transaction.id,
    'instrument_id': transaction.instrumentId,
    'type': transaction.type.storageValue,
    'executed_at': transaction.executedAt.toUtc().toIso8601String(),
    'quantity': transaction.quantity,
    'unit_price': transaction.unitPrice,
    'currency': transaction.currency,
    'commission': transaction.commission,
    'note': transaction.note,
  };

  Map<String, dynamic> _alertJson(PositionAlertSettings alert) => {
    'instrument_id': alert.instrumentId,
    'target_price': alert.targetPrice,
    'invalidation_price': alert.invalidationPrice,
    'updated_at': alert.updatedAt.toUtc().toIso8601String(),
  };

  List<Instrument> _parseBackupInstruments(Object? raw) => _listMap(raw)
      .map((item) {
        try {
          return Instrument(
            id: _requiredString(item, 'id'),
            symbol: _requiredString(item, 'symbol'),
            providerSymbol: _requiredString(item, 'provider_symbol'),
            name: _requiredString(item, 'name'),
            exchange: _requiredString(item, 'exchange'),
            currency: _requiredString(item, 'currency'),
            region: MarketRegion.values.byName(_requiredString(item, 'region')),
            isActive: item['is_active'] as bool? ?? false,
            isPersonal: item['is_personal'] as bool? ?? false,
            sortOrder: (item['sort_order'] as num?)?.toInt() ?? 0,
          );
        } catch (_) {
          throw const MarketDataException(
            ProviderErrorKind.malformedResponse,
            'El respaldo contiene una accion invalida.',
          );
        }
      })
      .toList(growable: false);

  List<PortfolioTransaction> _parseBackupTransactions(Object? raw) =>
      _listMap(raw)
          .map((item) {
            try {
              final type = _requiredString(item, 'type');
              if (type != PortfolioTransactionType.buy.storageValue &&
                  type != PortfolioTransactionType.sell.storageValue) {
                throw const FormatException();
              }
              final date = DateTime.tryParse(
                _requiredString(item, 'executed_at'),
              );
              if (date == null) throw const FormatException();
              return PortfolioTransaction(
                id: _requiredString(item, 'id'),
                instrumentId: _requiredString(item, 'instrument_id'),
                type: portfolioTransactionTypeFromStorage(type),
                executedAt: date,
                quantity: _requiredDouble(item, 'quantity'),
                unitPrice: _requiredDouble(item, 'unit_price'),
                currency: _requiredString(item, 'currency'),
                commission: _doubleOrDefault(item['commission']),
                note: item['note']?.toString(),
              );
            } catch (_) {
              throw const MarketDataException(
                ProviderErrorKind.malformedResponse,
                'El respaldo contiene un movimiento invalido.',
              );
            }
          })
          .toList(growable: false);

  List<PositionAlertSettings> _parseBackupAlerts(Object? raw) => _listMap(raw)
      .map((item) {
        try {
          final date = DateTime.tryParse(item['updated_at']?.toString() ?? '');
          return PositionAlertSettings(
            instrumentId: _requiredString(item, 'instrument_id'),
            targetPrice: _nullableDouble(item['target_price']),
            invalidationPrice: _nullableDouble(item['invalidation_price']),
            updatedAt: date ?? _clock.now().toUtc(),
          );
        } catch (_) {
          throw const MarketDataException(
            ProviderErrorKind.malformedResponse,
            'El respaldo contiene una alerta invalida.',
          );
        }
      })
      .toList(growable: false);

  List<Map<String, dynamic>> _listMap(Object? raw) {
    if (raw is! List) {
      throw const MarketDataException(
        ProviderErrorKind.malformedResponse,
        'El respaldo no contiene listas validas.',
      );
    }
    return raw
        .whereType<Map>()
        .map(
          (item) => item.map((key, value) => MapEntry(key.toString(), value)),
        )
        .toList(growable: false);
  }

  String _requiredString(Map<String, dynamic> item, String key) {
    final value = item[key]?.toString().trim() ?? '';
    if (value.isEmpty) throw const FormatException();
    return value;
  }

  double _requiredDouble(Map<String, dynamic> item, String key) {
    final value = _nullableDouble(item[key]);
    if (value == null) throw const FormatException();
    return value;
  }

  double _doubleOrDefault(Object? value) => _nullableDouble(value) ?? 0;

  double? _nullableDouble(Object? value) => value is num
      ? value.toDouble()
      : double.tryParse(value?.toString() ?? '');

  Future<SyncOutcome> refreshDaily({
    void Function(int completed, int total)? onProgress,
  }) async {
    await _ensureConnected();
    final instruments = await database.getTrackedInstruments();
    var updated = 0;
    final failures = <String>[];
    for (var index = 0; index < instruments.length; index++) {
      final instrument = instruments[index];
      try {
        final token = await _tokenFor(instrument.region);
        if (token == null) {
          failures.add('${instrument.symbol}: falta configurar su proveedor');
          continue;
        }
        await _refreshDailyForInstrument(instrument, token);
        updated++;
      } on MarketDataException catch (error) {
        failures.add('${instrument.symbol}: ${error.message}');
      } catch (_) {
        failures.add('${instrument.symbol}: respuesta inesperada');
      } finally {
        onProgress?.call(index + 1, instruments.length);
      }
    }
    final completedAt = _clock.now().toUtc();
    await database.writeSetting(
      'last_daily_refresh',
      completedAt.toIso8601String(),
    );
    return SyncOutcome(
      updated: updated,
      failures: failures,
      completedAt: completedAt,
    );
  }

  Future<void> _refreshDailyForInstrument(
    Instrument instrument,
    String token,
  ) async {
    final existing = await database.getBars(instrument.id);
    final end = _clock.now().toUtc();
    final start = existing.isEmpty
        ? DateTime.utc(end.year - 2, end.month, end.day)
        : existing.last.date.subtract(const Duration(days: 7));
    if (instrument.region == MarketRegion.unitedStates) {
      await _consumeTwelveData(1);
    } else {
      final calendarDays = math.max(1, end.difference(start).inDays);
      final estimatedSessions = (calendarDays * 5 / 7).ceil();
      final estimatedCredits = math.max(
        1,
        (estimatedSessions * 96 / 1024).ceil(),
      );
      await _consumeDataBursatil(estimatedCredits);
    }
    final bars = await providers
        .providerFor(instrument.region)
        .fetchDailyBars(
          instrument: instrument,
          start: start,
          end: end,
          token: token,
        );
    await database.upsertBars(bars);
  }

  Future<bool> isDailyRefreshDue() async {
    final value = await database.readSetting('last_daily_refresh');
    final last = value == null ? null : DateTime.tryParse(value)?.toUtc();
    return last == null ||
        _clock.now().toUtc().difference(last) >= const Duration(hours: 18);
  }

  Future<SyncOutcome> refreshPriorityQuotes({
    Iterable<String> candidateIds = const [],
    Iterable<String> positionIds = const [],
  }) async {
    await _ensureConnected();
    final candidateSet = candidateIds.toSet();
    final positionSet = positionIds.toSet();
    final all = await database.getAllInstruments();
    final priority = all
        .where(
          (item) =>
              item.isPersonal ||
              candidateSet.contains(item.id) ||
              positionSet.contains(item.id),
        )
        .toList(growable: false);
    var updated = 0;
    final failures = <String>[];
    for (final region in MarketRegion.values) {
      final regional = priority.where((item) => item.region == region).toList();
      if (regional.isEmpty) continue;
      final token = await _tokenFor(region);
      if (token == null) {
        failures.add(
          region == MarketRegion.unitedStates
              ? 'Falta configurar Twelve Data.'
              : 'Falta configurar DataBursatil.',
        );
        continue;
      }
      final chunkSize = region == MarketRegion.unitedStates ? 7 : 50;
      for (var offset = 0; offset < regional.length; offset += chunkSize) {
        final chunk = regional.sublist(
          offset,
          math.min(offset + chunkSize, regional.length),
        );
        try {
          if (region == MarketRegion.unitedStates) {
            await _consumeTwelveData(chunk.length);
          } else {
            await _consumeDataBursatil(2);
          }
          final quotes = await providers
              .providerFor(region)
              .fetchQuotes(instruments: chunk, token: token);
          await database.upsertQuotes(quotes);
          updated += quotes.length;
        } on MarketDataException catch (error) {
          failures.add(error.message);
        }
      }
    }
    return SyncOutcome(
      updated: updated,
      failures: failures,
      completedAt: _clock.now().toUtc(),
    );
  }

  Future<Map<String, List<DailyBar>>> loadAllBars() async {
    final instruments = await database.getActiveInstruments();
    return {
      for (final instrument in instruments)
        instrument.id: await database.getBars(instrument.id),
    };
  }

  Future<Map<String, QuotaSnapshot>> quotas() => database.latestQuotas();

  Future<String?> _tokenFor(MarketRegion region) => switch (region) {
    MarketRegion.unitedStates => credentials.readTwelveData(),
    MarketRegion.mexico => credentials.readDataBursatil(),
  };

  String _instrumentId(SymbolMatch match) {
    final normalizedSymbol = match.symbol.trim().toUpperCase();
    final prefix = match.region == MarketRegion.unitedStates ? 'US' : 'MX';
    return '$prefix:$normalizedSymbol';
  }

  Instrument _instrumentFromMatch(
    SymbolMatch match, {
    required bool isActive,
    int sortOrder = 0,
  }) {
    final normalizedSymbol = match.symbol.trim().toUpperCase();
    return Instrument(
      id: _instrumentId(match),
      symbol: normalizedSymbol,
      providerSymbol: match.providerSymbol.trim().toUpperCase(),
      name: match.name,
      exchange: match.exchange,
      currency: match.currency,
      region: match.region,
      isActive: isActive,
      isPersonal: !isActive,
      sortOrder: sortOrder,
    );
  }

  Future<void> _ensureConnected() async {
    final connectivity = await _connectivity.checkConnectivity();
    if (connectivity.every((result) => result == ConnectivityResult.none)) {
      throw const MarketDataException(
        ProviderErrorKind.network,
        'No hay conexion. Se muestran los ultimos datos guardados.',
      );
    }
  }

  Future<void> _consumeTwelveData(int cost) async {
    final now = _clock.now().toUtc();
    _twelveDataCalls.removeWhere(
      (value) => now.difference(value) >= const Duration(minutes: 1),
    );
    if (_twelveDataCalls.length + cost > 7) {
      final wait =
          const Duration(minutes: 1) - now.difference(_twelveDataCalls.first);
      await Future<void>.delayed(wait);
      _twelveDataCalls.clear();
    }
    final period = DateFormat('yyyy-MM-dd').format(now);
    final quota = await database.readQuota(
      provider: 'twelve_data',
      periodKey: period,
      limit: 600,
    );
    if (quota.consumed + cost > quota.limit) {
      throw const MarketDataException(
        ProviderErrorKind.quotaExhausted,
        'Se alcanzo el limite diario seguro de Twelve Data.',
      );
    }
    _twelveDataCalls.addAll(List.filled(cost, now));
    await database.writeQuota(
      QuotaSnapshot(
        provider: quota.provider,
        consumed: quota.consumed + cost,
        limit: quota.limit,
        periodKey: quota.periodKey,
      ),
    );
  }

  Future<void> _consumeDataBursatil(int cost) async {
    final now = _clock.now().toUtc();
    final period = DateFormat('yyyy-MM').format(now);
    final quota = await database.readQuota(
      provider: 'data_bursatil',
      periodKey: period,
      limit: 180000,
    );
    if (quota.consumed + cost > quota.limit) {
      throw const MarketDataException(
        ProviderErrorKind.quotaExhausted,
        'Se alcanzo el limite mensual seguro de DataBursatil.',
      );
    }
    await database.writeQuota(
      QuotaSnapshot(
        provider: quota.provider,
        consumed: quota.consumed + cost,
        limit: quota.limit,
        periodKey: quota.periodKey,
      ),
    );
  }
}
