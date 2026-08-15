import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../domain/models.dart' as domain;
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
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'monitor_acciones'));

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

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
    if ((await instruments.count().getSingle()) > 0) return;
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
      );
    });
  }

  Future<void> setPersonal(String instrumentId, bool value) async {
    await (update(instruments)..where((row) => row.id.equals(instrumentId)))
        .write(InstrumentsCompanion(isPersonal: Value(value)));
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

  Future<Map<String, domain.QuotaSnapshot>> latestQuotas() async {
    final rows = await select(quotaUsages).get();
    final result = <String, domain.QuotaSnapshot>{};
    for (final row in rows) {
      final existing = result[row.provider];
      if (existing == null ||
          row.updatedAt.isAfter(
            rows
                .firstWhere(
                  (candidate) =>
                      candidate.provider == existing.provider &&
                      candidate.periodKey == existing.periodKey,
                )
                .updatedAt,
          )) {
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

  Future<void> saveStrategyCandidates({
    required String runId,
    required String strategyId,
    required int strategyVersion,
    required DateTime startedAt,
    required List<domain_strategy.RankedCandidate> candidates,
  }) async {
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
          candidates
              .map(
                (candidate) => StrategyResultsCompanion.insert(
                  runId: runId,
                  instrumentId: candidate.instrument.id,
                  rank: Value(candidate.rank),
                  score: candidate.evaluation.score,
                  eligible: candidate.evaluation.eligible,
                  componentsJson: jsonEncode(candidate.evaluation.components),
                  favorableReasonsJson: jsonEncode(
                    candidate.evaluation.favorableReasons,
                  ),
                  risksJson: jsonEncode(candidate.evaluation.risks),
                ),
              )
              .toList(),
        );
      });
    });
  }

  Future<bool> insertAlertIfNew({
    required String dedupeKey,
    required String instrumentId,
    required String type,
    required String message,
  }) async {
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
}
