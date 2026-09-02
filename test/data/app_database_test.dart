import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:monitoreoacciones/data/database/app_database.dart';
import 'package:monitoreoacciones/data/seed_instruments.dart';
import 'package:monitoreoacciones/domain/models.dart';
import 'package:monitoreoacciones/domain/portfolio.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => database.close());

  test('siembra el universo una sola vez', () async {
    await database.seedInstruments(buildSeedInstruments());
    await database.seedInstruments(buildSeedInstruments());

    final instruments = await database.getActiveInstruments();

    expect(instruments, hasLength(50));
    expect(
      instruments.where((item) => item.region == MarketRegion.mexico),
      hasLength(20),
    );
  });

  test('reemplaza barras y cotizaciones de forma idempotente', () async {
    await database.seedInstruments(buildSeedInstruments());
    final date = DateTime.utc(2026, 8, 14);
    await database.upsertBars([
      DailyBar(instrumentId: 'US:AAPL', date: date, close: 200, turnover: 1000),
      DailyBar(instrumentId: 'US:AAPL', date: date, close: 201, turnover: 1100),
    ]);
    await database.upsertQuotes([
      Quote(
        instrumentId: 'US:AAPL',
        price: 201,
        previousClose: 200,
        changePercent: 0.5,
        asOf: DateTime.utc(2026, 8, 14, 20),
        source: 'test',
      ),
    ]);

    final bars = await database.getBars('US:AAPL');
    final quotes = await database.watchQuotes().first;

    expect(bars, hasLength(1));
    expect(bars.single.close, 201);
    expect(quotes['US:AAPL']?.price, 201);
  });

  test('conserva una accion personal al quitarla del universo', () async {
    await database.seedInstruments(buildSeedInstruments());

    await database.setPersonal('US:AAPL', true);
    await database.setActive('US:AAPL', false);

    final personal = await database.getPersonalInstruments();
    final active = await database.getActiveInstruments();
    final tracked = await database.getTrackedInstruments();

    expect(personal.map((item) => item.id), contains('US:AAPL'));
    expect(active.map((item) => item.id), isNot(contains('US:AAPL')));
    expect(tracked.map((item) => item.id), contains('US:AAPL'));
  });

  test('persiste movimientos y niveles de alerta', () async {
    await database.seedInstruments(buildSeedInstruments());
    final movement = PortfolioTransaction(
      id: 'movement-1',
      instrumentId: 'US:AAPL',
      type: PortfolioTransactionType.buy,
      executedAt: DateTime.utc(2026, 8, 1),
      quantity: 1.5,
      unitPrice: 200,
      currency: 'USD',
      commission: 1,
    );
    await database.upsertPortfolioTransaction(movement);
    await database.upsertPositionAlertSettings(
      PositionAlertSettings(
        instrumentId: 'US:AAPL',
        targetPrice: 250,
        invalidationPrice: 170,
        updatedAt: DateTime.utc(2026, 8, 2),
      ),
    );

    expect((await database.getPortfolioTransactions()).single.quantity, 1.5);
    final alerts = await database.watchPositionAlertSettings().first;
    expect(alerts['US:AAPL']?.targetPrice, 250);

    await database.replacePortfolioData([movement], const []);
    expect((await database.getPortfolioTransactions()).single.id, 'movement-1');
    expect((await database.watchPositionAlertSettings().first), isEmpty);
  });
}
