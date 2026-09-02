import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:monitoreoacciones/data/database/app_database.dart';
import 'package:monitoreoacciones/data/market_repository.dart';
import 'package:monitoreoacciones/data/providers/data_bursatil_provider.dart';
import 'package:monitoreoacciones/data/providers/twelve_data_provider.dart';
import 'package:monitoreoacciones/data/secure_credentials.dart';
import 'package:monitoreoacciones/domain/market_data_provider.dart';
import 'package:monitoreoacciones/domain/models.dart';
import 'package:monitoreoacciones/domain/portfolio.dart';

void main() {
  late AppDatabase database;
  late MarketRepository repository;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    repository = MarketRepository(
      database: database,
      providers: CompositeMarketDataProvider(
        unitedStates: TwelveDataProvider(),
        mexico: DataBursatilProvider(),
      ),
      credentials: SecureCredentials(),
    );
  });

  tearDown(() => database.close());

  test('permite cinco personales fuera del universo de 50', () async {
    await repository.initialize();
    for (var index = 0; index < 5; index++) {
      await repository.addPersonalInstrument(
        SymbolMatch(
          symbol: 'NUN$index',
          providerSymbol: 'NUN$index',
          name: 'Personal $index',
          exchange: 'BMV',
          currency: 'MXN',
          region: MarketRegion.mexico,
        ),
      );
    }

    final active = await database.getActiveInstruments();
    final personal = await database.getPersonalInstruments();

    expect(active, hasLength(50));
    expect(personal, hasLength(5));
    expect(personal.every((item) => !item.isActive), isTrue);
    await expectLater(
      repository.addPersonalInstrument(
        const SymbolMatch(
          symbol: 'NUN',
          providerSymbol: 'NUN',
          name: 'Nu Holdings Ltd.',
          exchange: 'BMV',
          currency: 'MXN',
          region: MarketRegion.mexico,
        ),
      ),
      throwsA(isA<MarketDataException>()),
    );
  });

  test('exporta, importa y reemplaza el respaldo personal', () async {
    await repository.initialize();
    await repository.savePortfolioTransaction(
      PortfolioTransaction(
        id: 'backup-movement',
        instrumentId: 'US:AAPL',
        type: PortfolioTransactionType.buy,
        executedAt: DateTime.utc(2026, 8, 1),
        quantity: 2.5,
        unitPrice: 200,
        currency: 'USD',
      ),
    );
    await repository.savePositionAlertSettings(
      PositionAlertSettings(
        instrumentId: 'US:AAPL',
        targetPrice: 250,
        invalidationPrice: 170,
        updatedAt: DateTime.utc(2026, 8, 2),
      ),
    );

    final backup = await repository.exportPersonalBackup();
    await repository.deletePortfolioTransaction('backup-movement');
    await repository.importPersonalBackup(backup);

    expect((await database.getPortfolioTransactions()).single.quantity, 2.5);
    expect(
      (await database.watchPositionAlertSettings().first)['US:AAPL']
          ?.invalidationPrice,
      170,
    );
  });

  test('genera una alerta de portafolio una sola vez por sesión', () async {
    await repository.initialize();
    await repository.savePortfolioTransaction(
      PortfolioTransaction(
        id: 'alert-movement',
        instrumentId: 'US:AAPL',
        type: PortfolioTransactionType.buy,
        executedAt: DateTime.utc(2026, 8, 1),
        quantity: 1,
        unitPrice: 200,
        currency: 'USD',
      ),
    );
    await repository.savePositionAlertSettings(
      PositionAlertSettings(
        instrumentId: 'US:AAPL',
        targetPrice: 250,
        updatedAt: DateTime.utc(2026, 8, 2),
      ),
    );
    await database.upsertQuotes([
      Quote(
        instrumentId: 'US:AAPL',
        price: 255,
        previousClose: 245,
        changePercent: 4,
        asOf: DateTime.utc(2026, 8, 15, 20),
        source: 'test',
      ),
    ]);

    final first = await repository.evaluatePortfolioAlerts();
    final second = await repository.evaluatePortfolioAlerts();

    expect(first.messages, hasLength(1));
    expect(second.messages, isEmpty);
  });
}
