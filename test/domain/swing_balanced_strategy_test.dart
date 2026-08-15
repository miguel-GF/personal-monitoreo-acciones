import 'package:flutter_test/flutter_test.dart';
import 'package:monitoreoacciones/domain/models.dart';
import 'package:monitoreoacciones/domain/strategy.dart';
import 'package:monitoreoacciones/domain/swing_balanced_strategy.dart';

void main() {
  const strategy = SwingBalancedStrategy();
  const instrument = Instrument(
    id: 'US:TEST',
    symbol: 'TEST',
    providerSymbol: 'TEST',
    name: 'Test',
    exchange: 'US',
    currency: 'USD',
    region: MarketRegion.unitedStates,
  );

  test('rechaza series con menos de 220 sesiones', () {
    final result = strategy.evaluate(
      StrategyContext(instrument: instrument, bars: _bars(219)),
    );

    expect(result.eligible, isFalse);
    expect(result.score, 0);
    expect(result.risks.single, contains('220'));
  });

  test('puntua una tendencia positiva de forma reproducible', () {
    final context = StrategyContext(instrument: instrument, bars: _bars(260));

    final first = strategy.evaluate(context);
    final second = strategy.evaluate(context);

    expect(first.eligible, isTrue);
    expect(first.score, greaterThanOrEqualTo(70));
    expect(first.score, second.score);
    expect(
      first.components.keys,
      containsAll(<String>['Tendencia', 'Momentum']),
    );
    expect(first.favorableReasons, isNotEmpty);
  });
}

List<DailyBar> _bars(int count) => [
  for (var index = 0; index < count; index++)
    DailyBar(
      instrumentId: 'US:TEST',
      date: DateTime.utc(2024, 1, 1).add(Duration(days: index)),
      close: 100 + index * 0.5,
      volume: 1000000 + index * 1000,
      turnover: (100 + index * 0.5) * (1000000 + index * 1000),
    ),
];
