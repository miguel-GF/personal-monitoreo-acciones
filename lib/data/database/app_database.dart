import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../domain/models.dart' as domain;
import '../../domain/portfolio.dart' as domain_portfolio;
import '../../domain/strategy.dart' as domain_strategy;

part 'app_database.g.dart';

@DataClassName('InstrumentRow')
class Instruments extends Table {
  TextColumn get id => text()();
  TextColumn get symbol => text()();
  TextColumn get providerSymbol => text()();
  TextColumn get name => text()();
  TextColumn get exchange => text()();
  TextColumn get currency => text()();
  TextColumn get region => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  BoolColumn get isPersonal => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('DailyBarRow')
class DailyBars extends Table {
  TextColumn get instrumentId => text().references(Instruments, #id)();
  DateTimeColumn get date => dateTime()();
  RealColumn get open => real().nullable()();
  RealColumn get high => real().nullable()();
  RealColumn get low => real().nullable()();
  RealColumn get close => real()();
  RealColumn get volume => real().nullable()();
  RealColumn get turnover => real()();
  BoolColumn get isProvisional =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {instrumentId, date};
}

class MarketQuotes extends Table {
  TextColumn get instrumentId => text().references(Instruments, #id)();
  RealColumn get price => real()();
  RealColumn get previousClose => real()();
  RealColumn get changePercent => real()();
  DateTimeColumn get asOf => dateTime()();
  TextColumn get source => text()();
  RealColumn get high => real().nullable()();
  RealColumn get low => real().nullable()();
  RealColumn get volume => real().nullable()();
  RealColumn get turnover => real().nullable()();
  BoolColumn get isDelayed => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {instrumentId};
}

class StrategyRuns extends Table {
  TextColumn get id => text()();
  TextColumn get strategyId => text()();
  IntColumn get strategyVersion => integer()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  TextColumn get status => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class StrategyResults extends Table {
  TextColumn get runId => text().references(StrategyRuns, #id)();
  TextColumn get instrumentId => text().references(Instruments, #id)();
  IntColumn get rank => integer().nullable()();
  RealColumn get score => real()();
  BoolColumn get eligible => boolean()();
  TextColumn get componentsJson => text()();
  TextColumn get favorableReasonsJson => text()();
  TextColumn get risksJson => text()();

  @override
  Set<Column<Object>> get primaryKey => {runId, instrumentId};
}

class AlertEvents extends Table {
  TextColumn get dedupeKey => text()();
  TextColumn get instrumentId => text().references(Instruments, #id)();
  TextColumn get type => text()();
  TextColumn get message => text()();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get notified => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {dedupeKey};
}

class QuotaUsages extends Table {
  TextColumn get provider => text()();
  TextColumn get periodKey => text()();
  IntColumn get consumed => integer()();
  IntColumn get limit => integer()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {provider, periodKey};
}

class SyncRuns extends Table {
  TextColumn get id => text()();
  TextColumn get scope => text()();
  TextColumn get status => text()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  TextColumn get message => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class SettingsEntries extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

@DataClassName('PortfolioTransactionRow')
class PortfolioTransactions extends Table {
  TextColumn get id => text()();
  TextColumn get instrumentId => text().references(Instruments, #id)();
  TextColumn get type => text()();
  DateTimeColumn get executedAt => dateTime()();
  RealColumn get quantity => real()();
  RealColumn get unitPrice => real()();
  TextColumn get currency => text()();
  RealColumn get commission => real().withDefault(const Constant(0))();
  TextColumn get note => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('PositionAlertSettingsRow')
class PositionAlerts extends Table {
  TextColumn get instrumentId => text().references(Instruments, #id)();
  RealColumn get targetPrice => real().nullable()();
  RealColumn get invalidationPrice => real().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {instrumentId};
}

@DriftDatabase(
  tables: [
    Instruments,
    DailyBars,
    MarketQuotes,
    StrategyRuns,
    StrategyResults,
    AlertEvents,
    QuotaUsages,
    SyncRuns,
    SettingsEntries,
    PortfolioTransactions,
    PositionAlerts,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'monitor_acciones'));

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(portfolioTransactions);
        await m.createTable(positionAlerts);
      }
    },
  );

  Stream<List<domain.Instrument>> watchInstruments() {
    final query = select(instruments)
      ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]);
    return query.watch().map(
      (rows) => rows.map(_instrumentFromRow).toList(growable: false),
    );
  }

  Future<List<domain.Instrument>> getActiveInstruments() async {
    final query = select(instruments)
      ..where((row) => row.isActive.equals(true))
      ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]);
    return (await query.get()).map(_instrumentFromRow).toList(growable: false);
  }

  Future<List<domain.Instrument>> getTrackedInstruments() async {
    final query = select(instruments)
      ..where((row) => row.isActive.equals(true) | row.isPersonal.equals(true))
      ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]);
    return (await query.get()).map(_instrumentFromRow).toList(growable: false);
  }

  Future<List<domain.Instrument>> getAllInstruments() async {
    final query = select(instruments)
      ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]);
    return (await query.get()).map(_instrumentFromRow).toList(growable: false);
  }

  Future<List<domain.Instrument>> getPersonalInstruments() async {
    final query = select(instruments)
      ..where((row) => row.isPersonal.equals(true))
      ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]);
    return (await query.get()).map(_instrumentFromRow).toList(growable: false);
  }

  Future<domain.Instrument?> getInstrument(String id) async {
    final row = await (select(
      instruments,
    )..where((item) => item.id.equals(id))).getSingleOrNull();
    return row == null ? null : _instrumentFromRow(row);
  }

  Stream<List<domain_portfolio.PortfolioTransaction>>
  watchPortfolioTransactions() {
    final query = select(portfolioTransactions)
      ..orderBy([(row) => OrderingTerm.desc(row.executedAt)]);
    return query.watch().map(
      (rows) => rows.map(_portfolioTransactionFromRow).toList(growable: false),
    );
  }

  Future<List<domain_portfolio.PortfolioTransaction>> getPortfolioTransactions({
    String? instrumentId,
  }) async {
    final query = select(portfolioTransactions);
    if (instrumentId != null) {
      query.where((row) => row.instrumentId.equals(instrumentId));
    }
    query.orderBy([(row) => OrderingTerm.asc(row.executedAt)]);
    return (await query.get())
        .map(_portfolioTransactionFromRow)
        .toList(growable: false);
  }

  Future<void> upsertPortfolioTransaction(
    domain_portfolio.PortfolioTransaction transaction,
  ) => into(portfolioTransactions).insertOnConflictUpdate(
    PortfolioTransactionsCompanion.insert(
      id: transaction.id,
      instrumentId: transaction.instrumentId,
      type: transaction.type.storageValue,
      executedAt: transaction.executedAt,
      quantity: transaction.quantity,
      unitPrice: transaction.unitPrice,
      currency: transaction.currency,
      commission: Value(transaction.commission),
      note: Value(transaction.note),
    ),
  );

  Future<void> deletePortfolioTransaction(String id) async {
    await (delete(
      portfolioTransactions,
    )..where((row) => row.id.equals(id))).go();
  }

  Stream<Map<String, domain_portfolio.PositionAlertSettings>>
  watchPositionAlertSettings() => positionAlerts.select().watch().map(
    (rows) => {
      for (final row in rows)
        row.instrumentId: domain_portfolio.PositionAlertSettings(
          instrumentId: row.instrumentId,
          targetPrice: row.targetPrice,
          invalidationPrice: row.invalidationPrice,
          updatedAt: row.updatedAt,
        ),
    },
  );

  Future<void> upsertPositionAlertSettings(
    domain_portfolio.PositionAlertSettings settings,
  ) => into(positionAlerts).insertOnConflictUpdate(
    PositionAlertsCompanion.insert(
      instrumentId: settings.instrumentId,
      targetPrice: Value(settings.targetPrice),
      invalidationPrice: Value(settings.invalidationPrice),
      updatedAt: settings.updatedAt,
    ),
  );

  Future<void> deletePositionAlertSettings(String instrumentId) async {
    await (delete(
      positionAlerts,
    )..where((row) => row.instrumentId.equals(instrumentId))).go();
  }

  Future<void> replacePortfolioData(
    List<domain_portfolio.PortfolioTransaction> transactions,
    List<domain_portfolio.PositionAlertSettings> alerts,
  ) async {
    await transaction(() async {
      await delete(portfolioTransactions).go();
      await delete(positionAlerts).go();
      if (transactions.isNotEmpty) {
        await batch((batch) {
          batch.insertAll(
            portfolioTransactions,
            transactions
                .map(
                  (item) => PortfolioTransactionsCompanion.insert(
                    id: item.id,
                    instrumentId: item.instrumentId,
                    type: item.type.storageValue,
                    executedAt: item.executedAt,
                    quantity: item.quantity,
                    unitPrice: item.unitPrice,
                    currency: item.currency,
                    commission: Value(item.commission),
                    note: Value(item.note),
                  ),
                )
                .toList(),
          );
        });
      }
      if (alerts.isNotEmpty) {
        await batch((batch) {
          batch.insertAll(
            positionAlerts,
            alerts
                .map(
                  (item) => PositionAlertsCompanion.insert(
                    instrumentId: item.instrumentId,
                    targetPrice: Value(item.targetPrice),
                    invalidationPrice: Value(item.invalidationPrice),
                    updatedAt: item.updatedAt,
                  ),
                )
                .toList(),
          );
        });
      }
    });
  }

  Future<void> upsertInstrument(domain.Instrument instrument) =>
      into(instruments).insertOnConflictUpdate(
        InstrumentsCompanion.insert(
          id: instrument.id,
          symbol: instrument.symbol,
          providerSymbol: instrument.providerSymbol,
          name: instrument.name,
          exchange: instrument.exchange,
          currency: instrument.currency,
          region: instrument.region.name,
          isActive: Value(instrument.isActive),
          isPersonal: Value(instrument.isPersonal),
          sortOrder: Value(instrument.sortOrder),
        ),
      );

  Future<void> seedInstruments(List<domain.Instrument> seed) async {
    await transaction(() async {
      final marker =
          await (select(settingsEntries)
                ..where((row) => row.key.equals('initial_universe_version')))
              .getSingleOrNull();
      if (marker != null) return;
      await batch((batch) {
        batch.insertAll(
          instruments,
          seed
              .map(
                (instrument) => InstrumentsCompanion.insert(
                  id: instrument.id,
                  symbol: instrument.symbol,
                  providerSymbol: instrument.providerSymbol,
                  name: instrument.name,
                  exchange: instrument.exchange,
                  currency: instrument.currency,
                  region: instrument.region.name,
                  isActive: Value(instrument.isActive),
                  isPersonal: Value(instrument.isPersonal),
                  sortOrder: Value(instrument.sortOrder),
                ),
              )
              .toList(),
          mode: InsertMode.insertOrIgnore,
        );
      });
      await into(settingsEntries).insertOnConflictUpdate(
        SettingsEntriesCompanion.insert(
          key: 'initial_universe_version',
          value: '1',
        ),
      );
    });
  }

  Future<void> setPersonal(String instrumentId, bool value) async {
    await (update(instruments)..where((row) => row.id.equals(instrumentId)))
        .write(InstrumentsCompanion(isPersonal: Value(value)));
  }

  Future<void> setActive(String instrumentId, bool value) async {
    await (update(instruments)..where((row) => row.id.equals(instrumentId)))
        .write(InstrumentsCompanion(isActive: Value(value)));
  }

  Future<void> upsertBars(List<domain.DailyBar> bars) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(
        dailyBars,
        bars
            .map(
              (bar) => DailyBarsCompanion.insert(
                instrumentId: bar.instrumentId,
                date: bar.date,
                open: Value(bar.open),
                high: Value(bar.high),
                low: Value(bar.low),
                close: bar.close,
                volume: Value(bar.volume),
                turnover: bar.turnover,
                isProvisional: Value(bar.isProvisional),
              ),
            )
            .toList(),
      );
    });
  }

  Future<List<domain.DailyBar>> getBars(String instrumentId) async {
    final query = select(dailyBars)
      ..where((row) => row.instrumentId.equals(instrumentId))
      ..orderBy([(row) => OrderingTerm.asc(row.date)]);
    return (await query.get())
        .map(
          (row) => domain.DailyBar(
            instrumentId: row.instrumentId,
            date: row.date,
            open: row.open,
            high: row.high,
            low: row.low,
            close: row.close,
            volume: row.volume,
            turnover: row.turnover,
            isProvisional: row.isProvisional,
          ),
        )
        .toList(growable: false);
  }

  Future<void> upsertQuotes(List<domain.Quote> values) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(
        marketQuotes,
        values
            .map(
              (quote) => MarketQuotesCompanion.insert(
                instrumentId: quote.instrumentId,
                price: quote.price,
                previousClose: quote.previousClose,
                changePercent: quote.changePercent,
                asOf: quote.asOf,
                source: quote.source,
                high: Value(quote.high),
                low: Value(quote.low),
                volume: Value(quote.volume),
                turnover: Value(quote.turnover),
                isDelayed: Value(quote.isDelayed),
              ),
            )
            .toList(),
      );
    });
  }

  Stream<Map<String, domain.Quote>> watchQuotes() =>
      marketQuotes.select().watch().map(
        (rows) => {
          for (final row in rows)
            row.instrumentId: domain.Quote(
              instrumentId: row.instrumentId,
              price: row.price,
              previousClose: row.previousClose,
              changePercent: row.changePercent,
              asOf: row.asOf,
              source: row.source,
              high: row.high,
              low: row.low,
              volume: row.volume,
              turnover: row.turnover,
              isDelayed: row.isDelayed,
            ),
        },
      );

  Future<domain.QuotaSnapshot> readQuota({
    required String provider,
    required String periodKey,
    required int limit,
  }) async {
    final query = select(quotaUsages)
      ..where(
        (row) =>
            row.provider.equals(provider) & row.periodKey.equals(periodKey),
      );
    final row = await query.getSingleOrNull();
    return domain.QuotaSnapshot(
      provider: provider,
      consumed: row?.consumed ?? 0,
      limit: row?.limit ?? limit,
      periodKey: periodKey,
    );
  }

  Future<void> writeQuota(domain.QuotaSnapshot quota) =>
      into(quotaUsages).insertOnConflictUpdate(
        QuotaUsagesCompanion.insert(
          provider: quota.provider,
          periodKey: quota.periodKey,
          consumed: quota.consumed,
          limit: quota.limit,
          updatedAt: DateTime.now().toUtc(),
        ),
      );

  Future<String?> readSetting(String key) async {
    final row = await (select(
      settingsEntries,
    )..where((entry) => entry.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> writeSetting(String key, String value) =>
      into(settingsEntries).insertOnConflictUpdate(
        SettingsEntriesCompanion.insert(key: key, value: value),
      );

  Future<Map<String, domain.QuotaSnapshot>> latestQuotas() async {
    final rows = await select(quotaUsages).get();
    final result = <String, domain.QuotaSnapshot>{};
    final latestDates = <String, DateTime>{};
    for (final row in rows) {
      final latest = latestDates[row.provider];
      if (latest == null || row.updatedAt.isAfter(latest)) {
        latestDates[row.provider] = row.updatedAt;
        result[row.provider] = domain.QuotaSnapshot(
          provider: row.provider,
          consumed: row.consumed,
          limit: row.limit,
          periodKey: row.periodKey,
        );
      }
    }
    return result;
  }

  Future<void> saveStrategyRunResults({
    required String runId,
    required String strategyId,
    required int strategyVersion,
    required DateTime startedAt,
    required List<domain_strategy.StrategyEvaluation> evaluations,
    required List<domain_strategy.RankedCandidate> candidates,
  }) async {
    final ranks = <String, int>{
      for (final candidate in candidates)
        candidate.instrument.id: candidate.rank,
    };
    await transaction(() async {
      await into(strategyRuns).insert(
        StrategyRunsCompanion.insert(
          id: runId,
          strategyId: strategyId,
          strategyVersion: strategyVersion,
          startedAt: startedAt,
          completedAt: Value(DateTime.now().toUtc()),
          status: 'completed',
        ),
      );
      await batch((batch) {
        batch.insertAll(
          strategyResults,
          evaluations
              .map(
                (evaluation) => StrategyResultsCompanion.insert(
                  runId: runId,
                  instrumentId: evaluation.instrumentId,
                  rank: Value(ranks[evaluation.instrumentId]),
                  score: evaluation.score,
                  eligible: evaluation.eligible,
                  componentsJson: jsonEncode(evaluation.components),
                  favorableReasonsJson: jsonEncode(evaluation.favorableReasons),
                  risksJson: jsonEncode(evaluation.risks),
                ),
              )
              .toList(),
        );
      });
    });
  }

  Future<List<String>> latestCandidateIds() async {
    final run =
        await (select(strategyRuns)
              ..where((row) => row.status.equals('completed'))
              ..orderBy([(row) => OrderingTerm.desc(row.completedAt)])
              ..limit(1))
            .getSingleOrNull();
    if (run == null) return const [];
    final query = select(strategyResults)
      ..where((row) => row.runId.equals(run.id) & row.rank.isNotNull())
      ..orderBy([(row) => OrderingTerm.asc(row.rank)]);
    return (await query.get())
        .map((row) => row.instrumentId)
        .toList(growable: false);
  }

  Future<List<domain_strategy.RankedCandidate>> loadLatestCandidates() async {
    final run =
        await (select(strategyRuns)
              ..where((row) => row.status.equals('completed'))
              ..orderBy([(row) => OrderingTerm.desc(row.completedAt)])
              ..limit(1))
            .getSingleOrNull();
    if (run == null) return const [];

    final resultQuery = select(strategyResults)
      ..where((row) => row.runId.equals(run.id) & row.rank.isNotNull())
      ..orderBy([(row) => OrderingTerm.asc(row.rank)]);
    final resultRows = await resultQuery.get();
    if (resultRows.isEmpty) return const [];

    final instrumentRows =
        await (select(instruments)..where(
              (row) => row.id.isIn(
                resultRows.map((result) => result.instrumentId).toList(),
              ),
            ))
            .get();
    final instrumentsById = {
      for (final row in instrumentRows) row.id: _instrumentFromRow(row),
    };

    return resultRows
        .where((row) => instrumentsById.containsKey(row.instrumentId))
        .map(
          (row) => domain_strategy.RankedCandidate(
            instrument: instrumentsById[row.instrumentId]!,
            rank: row.rank!,
            evaluation: domain_strategy.StrategyEvaluation(
              instrumentId: row.instrumentId,
              score: row.score,
              eligible: row.eligible,
              components: _doubleMap(row.componentsJson),
              favorableReasons: _stringList(row.favorableReasonsJson),
              risks: _stringList(row.risksJson),
            ),
          ),
        )
        .toList(growable: false);
  }

  Future<bool> insertAlertIfNew({
    required String dedupeKey,
    required String instrumentId,
    required String type,
    required String message,
  }) async {
    final existing = await (select(
      alertEvents,
    )..where((row) => row.dedupeKey.equals(dedupeKey))).getSingleOrNull();
    if (existing != null) return false;
    final inserted = await into(alertEvents).insert(
      AlertEventsCompanion.insert(
        dedupeKey: dedupeKey,
        instrumentId: instrumentId,
        type: type,
        message: message,
        createdAt: DateTime.now().toUtc(),
      ),
      mode: InsertMode.insertOrIgnore,
    );
    return inserted > 0;
  }

  Future<void> markAlertsNotified(List<String> keys) async {
    if (keys.isEmpty) return;
    await (update(alertEvents)..where((row) => row.dedupeKey.isIn(keys))).write(
      const AlertEventsCompanion(notified: Value(true)),
    );
  }

  domain_portfolio.PortfolioTransaction _portfolioTransactionFromRow(
    PortfolioTransactionRow row,
  ) => domain_portfolio.PortfolioTransaction(
    id: row.id,
    instrumentId: row.instrumentId,
    type: domain_portfolio.portfolioTransactionTypeFromStorage(row.type),
    executedAt: row.executedAt,
    quantity: row.quantity,
    unitPrice: row.unitPrice,
    currency: row.currency,
    commission: row.commission,
    note: row.note,
  );

  domain.Instrument _instrumentFromRow(InstrumentRow row) => domain.Instrument(
    id: row.id,
    symbol: row.symbol,
    providerSymbol: row.providerSymbol,
    name: row.name,
    exchange: row.exchange,
    currency: row.currency,
    region: domain.MarketRegion.values.byName(row.region),
    isActive: row.isActive,
    isPersonal: row.isPersonal,
    sortOrder: row.sortOrder,
  );

  Map<String, double> _doubleMap(String source) {
    final decoded = jsonDecode(source) as Map<String, dynamic>;
    return decoded.map(
      (key, value) => MapEntry(key, (value as num).toDouble()),
    );
  }

  List<String> _stringList(String source) =>
      (jsonDecode(source) as List<dynamic>).cast<String>();
}
