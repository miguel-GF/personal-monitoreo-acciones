import '../domain/models.dart';
import '../domain/strategy.dart';

class AppState {
  const AppState({
    this.instruments = const [],
    this.quotes = const {},
    this.candidates = const [],
    this.quotas = const {},
    this.freshness = DataFreshness.loading,
    this.initialized = false,
    this.isSyncing = false,
    this.syncCompleted = 0,
    this.syncTotal = 0,
    this.notificationsEnabled = true,
    this.automaticRefreshEnabled = true,
    this.twelveDataConfigured = false,
    this.dataBursatilConfigured = false,
    this.recentChanges = const [],
    this.lastUpdated,
    this.lastBackgroundRun,
    this.message,
  });

  final List<Instrument> instruments;
  final Map<String, Quote> quotes;
  final List<RankedCandidate> candidates;
  final Map<String, QuotaSnapshot> quotas;
  final DataFreshness freshness;
  final bool initialized;
  final bool isSyncing;
  final int syncCompleted;
  final int syncTotal;
  final bool notificationsEnabled;
  final bool automaticRefreshEnabled;
  final bool twelveDataConfigured;
  final bool dataBursatilConfigured;
  final List<String> recentChanges;
  final DateTime? lastUpdated;
  final DateTime? lastBackgroundRun;
  final String? message;

  List<Instrument> get personal =>
      instruments.where((item) => item.isPersonal).toList(growable: false);

  AppState copyWith({
    List<Instrument>? instruments,
    Map<String, Quote>? quotes,
    List<RankedCandidate>? candidates,
    Map<String, QuotaSnapshot>? quotas,
    DataFreshness? freshness,
    bool? initialized,
    bool? isSyncing,
    int? syncCompleted,
    int? syncTotal,
    bool? notificationsEnabled,
    bool? automaticRefreshEnabled,
    bool? twelveDataConfigured,
    bool? dataBursatilConfigured,
    List<String>? recentChanges,
    DateTime? lastUpdated,
    DateTime? lastBackgroundRun,
    String? message,
    bool clearMessage = false,
  }) => AppState(
    instruments: instruments ?? this.instruments,
    quotes: quotes ?? this.quotes,
    candidates: candidates ?? this.candidates,
    quotas: quotas ?? this.quotas,
    freshness: freshness ?? this.freshness,
    initialized: initialized ?? this.initialized,
    isSyncing: isSyncing ?? this.isSyncing,
    syncCompleted: syncCompleted ?? this.syncCompleted,
    syncTotal: syncTotal ?? this.syncTotal,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    automaticRefreshEnabled:
        automaticRefreshEnabled ?? this.automaticRefreshEnabled,
    twelveDataConfigured:
        twelveDataConfigured ?? this.twelveDataConfigured,
    dataBursatilConfigured:
        dataBursatilConfigured ?? this.dataBursatilConfigured,
    recentChanges: recentChanges ?? this.recentChanges,
    lastUpdated: lastUpdated ?? this.lastUpdated,
    lastBackgroundRun: lastBackgroundRun ?? this.lastBackgroundRun,
    message: clearMessage ? null : message ?? this.message,
  );
}
