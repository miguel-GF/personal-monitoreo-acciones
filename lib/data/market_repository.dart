import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:intl/intl.dart';

import '../domain/market_data_provider.dart';
import '../domain/models.dart';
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

  Future<void> addInstrument(SymbolMatch match) async {
    final active = await database.getActiveInstruments();
    final id = _instrumentId(match);
    final existing = await database.getInstrument(id);
    if (existing?.isActive == true) return;
    if (active.length >= 50) {
      throw const MarketDataException(
        ProviderErrorKind.unavailable,
        'El universo admite hasta 50 acciones activas.',
      );
    }
    if (existing != null) {
      await database.setActive(existing.id, true);
      return;
    }
    await database.upsertInstrument(
      _instrumentFromMatch(match, isActive: true),
    );
  }

  Future<void> addPersonalInstrument(SymbolMatch match) async {
    final id = _instrumentId(match);
    final existing = await database.getInstrument(id);
    if (existing?.isPersonal == true) return;
    final personal = await database.getPersonalInstruments();
    if (personal.length >= 5) {
      throw const MarketDataException(
        ProviderErrorKind.unavailable,
        'La lista personal admite hasta cinco acciones.',
      );
    }
    if (existing != null) {
      await database.setPersonal(existing.id, true);
      return;
    }
    final tracked = await database.getTrackedInstruments();
    await database.upsertInstrument(
      _instrumentFromMatch(match, isActive: false, sortOrder: tracked.length),
    );
  }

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

  Future<bool> isDailyRefreshDue() async {
    final value = await database.readSetting('last_daily_refresh');
    final last = value == null ? null : DateTime.tryParse(value)?.toUtc();
    return last == null ||
        _clock.now().toUtc().difference(last) >= const Duration(hours: 18);
  }

  Future<SyncOutcome> refreshPriorityQuotes({
    Iterable<String> candidateIds = const [],
  }) async {
    await _ensureConnected();
    final candidateSet = candidateIds.toSet();
    final all = await database.getTrackedInstruments();
    final priority = all
        .where((item) => item.isPersonal || candidateSet.contains(item.id))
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
