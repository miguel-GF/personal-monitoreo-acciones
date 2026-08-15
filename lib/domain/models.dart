enum MarketRegion { unitedStates, mexico }

enum DataFreshness { loading, fresh, stale, offline, error, quotaExhausted }

enum ProviderErrorKind {
  invalidCredentials,
  invalidSymbol,
  quotaExhausted,
  network,
  malformedResponse,
  unavailable,
}

class MarketDataException implements Exception {
  const MarketDataException(this.kind, this.message, {this.cause});

  final ProviderErrorKind kind;
  final String message;
  final Object? cause;

  @override
  String toString() => message;
}

class Instrument {
  const Instrument({
    required this.id,
    required this.symbol,
    required this.providerSymbol,
    required this.name,
    required this.exchange,
    required this.currency,
    required this.region,
    this.isActive = true,
    this.isPersonal = false,
    this.sortOrder = 0,
  });

  final String id;
  final String symbol;
  final String providerSymbol;
  final String name;
  final String exchange;
  final String currency;
  final MarketRegion region;
  final bool isActive;
  final bool isPersonal;
  final int sortOrder;

  Instrument copyWith({bool? isActive, bool? isPersonal, int? sortOrder}) =>
      Instrument(
        id: id,
        symbol: symbol,
        providerSymbol: providerSymbol,
        name: name,
        exchange: exchange,
        currency: currency,
        region: region,
        isActive: isActive ?? this.isActive,
        isPersonal: isPersonal ?? this.isPersonal,
        sortOrder: sortOrder ?? this.sortOrder,
      );
}

class DailyBar {
  const DailyBar({
    required this.instrumentId,
    required this.date,
    required this.close,
    required this.turnover,
    this.open,
    this.high,
    this.low,
    this.volume,
    this.isProvisional = false,
  });

  final String instrumentId;
  final DateTime date;
  final double? open;
  final double? high;
  final double? low;
  final double close;
  final double? volume;
  final double turnover;
  final bool isProvisional;
}

class Quote {
  const Quote({
    required this.instrumentId,
    required this.price,
    required this.previousClose,
    required this.changePercent,
    required this.asOf,
    required this.source,
    this.high,
    this.low,
    this.volume,
    this.turnover,
    this.isDelayed = false,
  });

  final String instrumentId;
  final double price;
  final double previousClose;
  final double changePercent;
  final DateTime asOf;
  final String source;
  final double? high;
  final double? low;
  final double? volume;
  final double? turnover;
  final bool isDelayed;
}

class SymbolMatch {
  const SymbolMatch({
    required this.symbol,
    required this.name,
    required this.exchange,
    required this.currency,
    required this.region,
    required this.providerSymbol,
  });

  final String symbol;
  final String name;
  final String exchange;
  final String currency;
  final MarketRegion region;
  final String providerSymbol;
}

class QuotaSnapshot {
  const QuotaSnapshot({
    required this.provider,
    required this.consumed,
    required this.limit,
    required this.periodKey,
  });

  final String provider;
  final int consumed;
  final int limit;
  final String periodKey;

  double get fraction => limit == 0 ? 0 : consumed / limit;
}
