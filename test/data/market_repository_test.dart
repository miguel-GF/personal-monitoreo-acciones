import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:monitoreoacciones/data/database/app_database.dart';
import 'package:monitoreoacciones/data/market_repository.dart';
import 'package:monitoreoacciones/data/providers/data_bursatil_provider.dart';
import 'package:monitoreoacciones/data/providers/twelve_data_provider.dart';
import 'package:monitoreoacciones/data/secure_credentials.dart';
import 'package:monitoreoacciones/domain/market_data_provider.dart';
import 'package:monitoreoacciones/domain/models.dart';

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
}
