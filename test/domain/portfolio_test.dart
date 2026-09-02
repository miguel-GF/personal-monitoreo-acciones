import 'package:flutter_test/flutter_test.dart';
import 'package:monitoreoacciones/domain/models.dart';
import 'package:monitoreoacciones/domain/portfolio.dart';

void main() {
  final instrument = Instrument(
    id: 'MX:NUN',
    symbol: 'NUN',
    providerSymbol: 'NUN',
    name: 'Nu Holdings Ltd.',
    exchange: 'BMV',
    currency: 'MXN',
    region: MarketRegion.mexico,
  );

  test('calcula costo promedio, venta parcial y rendimiento', () {
    final position = PortfolioCalculator.summarize(
      instrument: instrument,
      transactions: [
        PortfolioTransaction(
          id: 'buy-1',
          instrumentId: instrument.id,
          type: PortfolioTransactionType.buy,
          executedAt: DateTime.utc(2026, 1, 2),
          quantity: 10,
          unitPrice: 100,
          currency: 'MXN',
          commission: 10,
        ),
        PortfolioTransaction(
          id: 'buy-2',
          instrumentId: instrument.id,
          type: PortfolioTransactionType.buy,
          executedAt: DateTime.utc(2026, 1, 3),
          quantity: 5,
          unitPrice: 120,
          currency: 'MXN',
          commission: 5,
        ),
        PortfolioTransaction(
          id: 'sell-1',
          instrumentId: instrument.id,
          type: PortfolioTransactionType.sell,
          executedAt: DateTime.utc(2026, 1, 4),
          quantity: 8,
          unitPrice: 150,
          currency: 'MXN',
          commission: 4,
        ),
      ],
      quote: Quote(
        instrumentId: instrument.id,
        price: 160,
        previousClose: 155,
        changePercent: 3.22,
        asOf: DateTime.utc(2026, 1, 5),
        source: 'test',
      ),
    );

    expect(position.openQuantity, closeTo(7, 0.000001));
    expect(position.averageUnitCost, closeTo(107.666666, 0.000001));
    expect(position.costBasis, closeTo(753.666666, 0.000001));
    expect(position.realizedProfit, closeTo(334.666666, 0.000001));
    expect(position.marketValue, closeTo(1120, 0.000001));
    expect(position.sellNowProfit, closeTo(366.333333, 0.000001));
    expect(position.totalProfit, closeTo(701, 0.000001));
  });

  test('rechaza vender mas acciones de las abiertas', () {
    expect(
      () => PortfolioCalculator.summarize(
        instrument: instrument,
        transactions: [
          PortfolioTransaction(
            id: 'sell-1',
            instrumentId: instrument.id,
            type: PortfolioTransactionType.sell,
            executedAt: DateTime.utc(2026, 1, 4),
            quantity: 1,
            unitPrice: 100,
            currency: 'MXN',
          ),
        ],
      ),
      throwsStateError,
    );
  });
}
