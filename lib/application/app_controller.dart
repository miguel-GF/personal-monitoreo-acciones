import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database/app_database.dart';
import '../data/market_repository.dart';
import '../domain/models.dart';
import '../domain/portfolio.dart';
import '../domain/strategy_engine.dart';
import '../infrastructure/notification_service.dart';
import 'app_state.dart';
import 'strategy_monitor.dart';

class AppController extends StateNotifier<AppState> {
  AppController({
    required this.repository,
    required this.database,
    required this.notifications,
    StrategyEngine? strategyEngine,
  }) : _monitor = StrategyMonitor(
         database: database,
         repository: repository,
         notifications: notifications,
         engine: strategyEngine,
       ),
       super(const AppState());

  final MarketRepository repository;
  final AppDatabase database;
  final NotificationService notifications;
  final StrategyMonitor _monitor;
  StreamSubscription<List<Instrument>>? _instrumentsSubscription;
  StreamSubscription<Map<String, Quote>>? _quotesSubscription;
  StreamSubscription<List<PortfolioTransaction>>? _transactionsSubscription;
  StreamSubscription<Map<String, PositionAlertSettings>>?
  _positionAlertsSubscription;

  Future<void> initialize() async {
    try {
      await _initialize().timeout(const Duration(seconds: 20));
    } on TimeoutException {
      state = state.copyWith(
        initialized: true,
        freshness: DataFreshness.error,
        message:
            'La carga inicial tardó demasiado. Intenta abrir la app de nuevo.',
      );
    } on MarketDataException catch (error) {
      state = state.copyWith(
        initialized: true,
        freshness: _freshnessForError(error),
        message: error.message,
      );
    } catch (_) {
      state = state.copyWith(
        initialized: true,
        freshness: DataFreshness.error,
        message: 'No fue posible abrir los datos locales.',
      );
    }
  }

  Future<void> _initialize() async {
    await repository.initialize();
    final settings = await Future.wait<String?>([
      database.readSetting('notifications_enabled'),
      database.readSetting('automatic_refresh_enabled'),
      repository.credentials.readTwelveData(),
      repository.credentials.readDataBursatil(),
      database.readSetting('last_background_run'),
    ]);
    final previousCandidates = await database.loadLatestCandidates();
    state = state.copyWith(
      candidates: previousCandidates,
      notificationsEnabled: settings[0] != 'false',
      automaticRefreshEnabled: settings[1] != 'false',
      twelveDataConfigured: settings[2]?.isNotEmpty ?? false,
      dataBursatilConfigured: settings[3]?.isNotEmpty ?? false,
      lastBackgroundRun: DateTime.tryParse(settings[4] ?? ''),
    );
    _instrumentsSubscription = repository.watchInstruments().listen((items) {
      state = state.copyWith(instruments: items);
    });
    _quotesSubscription = repository.watchQuotes().listen((quotes) {
      final newest = quotes.values.isEmpty
          ? state.lastUpdated
          : quotes.values
                .map((quote) => quote.asOf)
                .reduce((left, right) => left.isAfter(right) ? left : right);
      state = state.copyWith(
        quotes: quotes,
        lastUpdated: newest,
        freshness: _freshnessFor(newest),
      );
    });
    _transactionsSubscription = database.watchPortfolioTransactions().listen((
      transactions,
    ) {
      state = state.copyWith(transactions: transactions);
    });
    _positionAlertsSubscription = database.watchPositionAlertSettings().listen((
      alerts,
    ) {
      state = state.copyWith(positionAlerts: alerts);
    });
    await _evaluate(notify: false);
    final quotas = await repository.quotas();
    state = state.copyWith(
      initialized: true,
      freshness: state.lastUpdated == null
          ? DataFreshness.stale
          : _freshnessFor(state.lastUpdated),
      quotas: quotas,
    );
    if (state.automaticRefreshEnabled &&
        (state.personal.isNotEmpty || state.candidates.isNotEmpty) &&
        state.freshness != DataFreshness.fresh) {
      unawaited(refreshQuick());
    }
  }

  Future<void> refreshAll() async {
    if (state.isSyncing) return;
    state = state.copyWith(
      isSyncing: true,
      syncCompleted: 0,
      syncTotal: state.instruments
          .where((item) => item.isActive || item.isPersonal)
          .length,
      clearMessage: true,
    );
    try {
      final outcome = await repository.refreshDaily(
        onProgress: (completed, total) {
          state = state.copyWith(syncCompleted: completed, syncTotal: total);
        },
      );
      await _evaluate(notify: true);
      await repository.refreshPriorityQuotes(
        candidateIds: state.candidates.map((item) => item.instrument.id),
        positionIds: state.positions.map((item) => item.instrument.id),
      );
      final portfolioAlerts = await _evaluatePortfolioAlerts(notify: true);
      state = state.copyWith(
        freshness: outcome.updated > 0 ? DataFreshness.fresh : state.freshness,
        lastUpdated: outcome.completedAt,
        message: _syncMessage(outcome, portfolioAlerts.messages),
        quotas: await repository.quotas(),
      );
    } on MarketDataException catch (error) {
      state = state.copyWith(
        freshness: _freshnessForError(error),
        message: error.message,
      );
    } finally {
      state = state.copyWith(isSyncing: false);
    }
  }

  Future<void> refreshQuick() async {
    if (state.isSyncing) return;
    state = state.copyWith(isSyncing: true, clearMessage: true);
    try {
      final outcome = await repository.refreshPriorityQuotes(
        candidateIds: state.candidates.map((item) => item.instrument.id),
        positionIds: state.positions.map((item) => item.instrument.id),
      );
      final portfolioAlerts = await _evaluatePortfolioAlerts(notify: true);
      state = state.copyWith(
        freshness: outcome.updated > 0 ? DataFreshness.fresh : state.freshness,
        lastUpdated: outcome.completedAt,
        message: outcome.updated == 0
            ? (portfolioAlerts.messages.isEmpty
                  ? 'No hay acciones prioritarias por actualizar.'
                  : portfolioAlerts.messages.join(' '))
            : (portfolioAlerts.messages.isEmpty
                  ? '${outcome.updated} cotizaciones actualizadas.'
                  : '${outcome.updated} cotizaciones actualizadas. ${portfolioAlerts.messages.join(' ')}'),
        quotas: await repository.quotas(),
      );
    } on MarketDataException catch (error) {
      state = state.copyWith(
        freshness: _freshnessForError(error),
        message: error.message,
      );
    } finally {
      state = state.copyWith(isSyncing: false);
    }
  }

  Future<void> setPersonal(Instrument instrument, bool value) async {
    try {
      await repository.setPersonal(instrument, value);
      state = state.copyWith(
        message: value
            ? '${instrument.symbol} se agrego a tu lista.'
            : '${instrument.symbol} se quito de tu lista.',
      );
    } on MarketDataException catch (error) {
      state = state.copyWith(message: error.message);
    }
  }

  Future<void> removeInstrument(Instrument instrument) async {
    await repository.removeInstrument(instrument);
    state = state.copyWith(
      message: '${instrument.symbol} se quito del universo.',
    );
  }

  Future<void> removePersonal(Instrument instrument) async {
    await repository.removePersonal(instrument);
    state = state.copyWith(
      message: '${instrument.symbol} se quito de Mis acciones.',
    );
  }

  Future<List<SymbolMatch>> search(String query, MarketRegion region) =>
      repository.search(query, region);

  Future<void> addInstrument(SymbolMatch match) async {
    try {
      final instrument = await repository.addInstrument(match);
      await repository.refreshInstrumentHistory(instrument);
      state = state.copyWith(
        message: '${match.symbol} se agrego al universo con historial cargado.',
      );
    } on MarketDataException catch (error) {
      state = state.copyWith(message: error.message);
      rethrow;
    }
  }

  Future<void> addPersonalInstrument(SymbolMatch match) async {
    try {
      final instrument = await repository.addPersonalInstrument(match);
      await repository.refreshInstrumentHistory(instrument);
      state = state.copyWith(
        message:
            '${match.symbol} se agrego a Mis acciones con historial cargado.',
      );
    } on MarketDataException catch (error) {
      state = state.copyWith(message: error.message);
      rethrow;
    }
  }

  Future<void> refreshInstrumentHistory(Instrument instrument) async {
    if (state.isSyncing) return;
    state = state.copyWith(isSyncing: true, clearMessage: true);
    try {
      await repository.refreshInstrumentHistory(instrument);
      state = state.copyWith(
        isSyncing: false,
        message: 'Historial de ${instrument.symbol} actualizado.',
        quotas: await repository.quotas(),
      );
    } on MarketDataException catch (error) {
      state = state.copyWith(
        isSyncing: false,
        freshness: _freshnessForError(error),
        message: error.message,
      );
    }
  }

  Future<void> savePortfolioTransaction(
    PortfolioTransaction transaction,
  ) async {
    try {
      await repository.savePortfolioTransaction(transaction);
      state = state.copyWith(
        message: transaction.isBuy
            ? 'Compra guardada en tu portafolio.'
            : 'Venta guardada en tu portafolio.',
      );
    } on MarketDataException catch (error) {
      state = state.copyWith(message: error.message);
      rethrow;
    }
  }

  Future<void> deletePortfolioTransaction(String id) async {
    try {
      await repository.deletePortfolioTransaction(id);
      state = state.copyWith(message: 'Movimiento eliminado.');
    } on MarketDataException catch (error) {
      state = state.copyWith(message: error.message);
      rethrow;
    }
  }

  Future<void> savePositionAlertSettings(PositionAlertSettings settings) async {
    try {
      await repository.savePositionAlertSettings(settings);
      state = state.copyWith(message: 'Alertas de posición guardadas.');
    } on MarketDataException catch (error) {
      state = state.copyWith(message: error.message);
      rethrow;
    }
  }

  Future<String> exportPersonalBackup() => repository.exportPersonalBackup();

  Future<void> importPersonalBackup(String source) async {
    await repository.importPersonalBackup(source);
    state = state.copyWith(message: 'Respaldo restaurado correctamente.');
  }

  Future<void> saveCredential(MarketRegion region, String token) async {
    await repository.saveCredential(region: region, token: token);
    final configured = token.trim().isNotEmpty;
    state = state.copyWith(
      twelveDataConfigured: region == MarketRegion.unitedStates
          ? configured
          : state.twelveDataConfigured,
      dataBursatilConfigured: region == MarketRegion.mexico
          ? configured
          : state.dataBursatilConfigured,
      message: configured
          ? 'Token validado y guardado de forma segura.'
          : 'Token eliminado.',
    );
  }

  Future<void> setNotificationsEnabled(bool value) async {
    await database.writeSetting('notifications_enabled', value.toString());
    state = state.copyWith(
      notificationsEnabled: value,
      message: value ? 'Alertas activadas.' : 'Alertas silenciadas.',
    );
  }

  Future<void> setAutomaticRefreshEnabled(bool value) async {
    await database.writeSetting('automatic_refresh_enabled', value.toString());
    state = state.copyWith(
      automaticRefreshEnabled: value,
      message: value
          ? 'Actualizacion automatica activada.'
          : 'Actualizacion automatica desactivada.',
    );
  }

  Future<void> _evaluate({required bool notify}) async {
    final result = await _monitor.evaluate(notify: notify);
    state = state.copyWith(
      candidates: result.candidates,
      recentChanges: result.changes,
    );
  }

  Future<PortfolioAlertOutcome> _evaluatePortfolioAlerts({
    required bool notify,
  }) async {
    final result = await repository.evaluatePortfolioAlerts();
    if (notify && state.notificationsEnabled && result.messages.isNotEmpty) {
      await notifications.showPortfolioAlerts(result.messages);
      await database.markAlertsNotified(result.keys);
    }
    return result;
  }

  String _syncMessage(SyncOutcome outcome, List<String> portfolioAlerts) {
    final base = outcome.failures.isEmpty
        ? 'Datos y estrategia actualizados.'
        : '${outcome.updated} acciones actualizadas; ${outcome.failures.length} pendientes.';
    return portfolioAlerts.isEmpty
        ? base
        : '$base ${portfolioAlerts.join(' ')}';
  }

  DataFreshness _freshnessFor(DateTime? updated) {
    if (updated == null) return DataFreshness.stale;
    return DateTime.now().toUtc().difference(updated.toUtc()) >
            const Duration(hours: 2)
        ? DataFreshness.stale
        : DataFreshness.fresh;
  }

  DataFreshness _freshnessForError(MarketDataException error) =>
      switch (error.kind) {
        ProviderErrorKind.network => DataFreshness.offline,
        ProviderErrorKind.quotaExhausted => DataFreshness.quotaExhausted,
        _ => DataFreshness.error,
      };

  @override
  void dispose() {
    _instrumentsSubscription?.cancel();
    _quotesSubscription?.cancel();
    _transactionsSubscription?.cancel();
    _positionAlertsSubscription?.cancel();
    super.dispose();
  }
}
