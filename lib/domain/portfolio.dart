import 'models.dart';

const _portfolioEpsilon = 0.00000001;

enum PortfolioTransactionType { buy, sell }

extension PortfolioTransactionTypeLabel on PortfolioTransactionType {
  String get storageValue => name;

  String get label => this == PortfolioTransactionType.buy ? 'Compra' : 'Venta';
}

PortfolioTransactionType portfolioTransactionTypeFromStorage(String value) =>
    value == PortfolioTransactionType.sell.name
    ? PortfolioTransactionType.sell
    : PortfolioTransactionType.buy;

class PortfolioTransaction {
  const PortfolioTransaction({
    required this.id,
    required this.instrumentId,
    required this.type,
    required this.executedAt,
    required this.quantity,
    required this.unitPrice,
    required this.currency,
    this.commission = 0,
    this.note,
  });

  final String id;
  final String instrumentId;
  final PortfolioTransactionType type;
  final DateTime executedAt;
  final double quantity;
  final double unitPrice;
  final String currency;
  final double commission;
  final String? note;

  bool get isBuy => type == PortfolioTransactionType.buy;

  double get amount => quantity * unitPrice;

  double get cashAmount => isBuy ? amount + commission : -(amount - commission);

  PortfolioTransaction copyWith({
    String? id,
    String? instrumentId,
    PortfolioTransactionType? type,
    DateTime? executedAt,
    double? quantity,
    double? unitPrice,
    String? currency,
    double? commission,
    String? note,
  }) => PortfolioTransaction(
    id: id ?? this.id,
    instrumentId: instrumentId ?? this.instrumentId,
    type: type ?? this.type,
    executedAt: executedAt ?? this.executedAt,
    quantity: quantity ?? this.quantity,
    unitPrice: unitPrice ?? this.unitPrice,
    currency: currency ?? this.currency,
    commission: commission ?? this.commission,
    note: note ?? this.note,
  );
}

class PositionAlertSettings {
  const PositionAlertSettings({
    required this.instrumentId,
    this.targetPrice,
    this.invalidationPrice,
    required this.updatedAt,
  });

  final String instrumentId;
  final double? targetPrice;
  final double? invalidationPrice;
  final DateTime updatedAt;
}

class PositionSummary {
  const PositionSummary({
    required this.instrument,
    required this.openQuantity,
    required this.averageUnitCost,
    required this.costBasis,
    required this.realizedProfit,
    required this.realizedCostBasis,
    required this.currentPrice,
    required this.currency,
  });

  final Instrument instrument;
  final double openQuantity;
  final double averageUnitCost;
  final double costBasis;
  final double realizedProfit;
  final double realizedCostBasis;
  final double? currentPrice;
  final String currency;

  bool get isOpen => openQuantity > _portfolioEpsilon;

  double? get marketValue =>
      currentPrice == null ? null : openQuantity * currentPrice!;

  double? get unrealizedProfit =>
      marketValue == null ? null : marketValue! - costBasis;

  // This is before taxes and before any future selling commission.
  double? get sellNowProfit => unrealizedProfit;

  double get totalProfit => realizedProfit + (unrealizedProfit ?? 0);

  double? get unrealizedPercent => costBasis == 0 || unrealizedProfit == null
      ? null
      : unrealizedProfit! / costBasis * 100;

  double? get realizedPercent =>
      realizedCostBasis == 0 ? null : realizedProfit / realizedCostBasis * 100;

  double? get totalReturnPercent {
    final totalCost = costBasis + realizedCostBasis;
    return totalCost == 0 || marketValue == null
        ? null
        : totalProfit / totalCost * 100;
  }
}

class PortfolioCalculator {
  const PortfolioCalculator._();

  static const _epsilon = 0.00000001;

  static PositionSummary summarize({
    required Instrument instrument,
    required Iterable<PortfolioTransaction> transactions,
    Quote? quote,
  }) {
    final ordered =
        transactions
            .where((transaction) => transaction.instrumentId == instrument.id)
            .toList()
          ..sort((left, right) {
            final date = left.executedAt.compareTo(right.executedAt);
            return date == 0 ? left.id.compareTo(right.id) : date;
          });

    var openQuantity = 0.0;
    var costBasis = 0.0;
    var realizedProfit = 0.0;
    var realizedCostBasis = 0.0;

    for (final transaction in ordered) {
      if (transaction.isBuy) {
        openQuantity += transaction.quantity;
        costBasis +=
            transaction.quantity * transaction.unitPrice +
            transaction.commission;
        continue;
      }

      if (transaction.quantity > openQuantity + _epsilon) {
        throw StateError(
          'La venta de ${transaction.quantity} excede la posición abierta de $openQuantity.',
        );
      }
      final averageCost = openQuantity == 0 ? 0 : costBasis / openQuantity;
      final removedCost = averageCost * transaction.quantity;
      final proceeds =
          transaction.quantity * transaction.unitPrice - transaction.commission;
      realizedProfit += proceeds - removedCost;
      realizedCostBasis += removedCost;
      openQuantity -= transaction.quantity;
      costBasis -= removedCost;

      if (openQuantity.abs() <= _epsilon) {
        openQuantity = 0;
        costBasis = 0;
      }
    }

    return PositionSummary(
      instrument: instrument,
      openQuantity: openQuantity,
      averageUnitCost: openQuantity == 0 ? 0 : costBasis / openQuantity,
      costBasis: costBasis,
      realizedProfit: realizedProfit,
      realizedCostBasis: realizedCostBasis,
      currentPrice: quote?.price,
      currency: instrument.currency,
    );
  }
}
