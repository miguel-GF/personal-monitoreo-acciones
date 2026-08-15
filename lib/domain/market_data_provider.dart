import 'models.dart';

abstract interface class MarketDataProvider {
  String get id;

  Future<void> validateCredential(String token);

  Future<List<SymbolMatch>> searchSymbols(String query, String token);

  Future<List<DailyBar>> fetchDailyBars({
    required Instrument instrument,
    required DateTime start,
    required DateTime end,
    required String token,
  });

  Future<List<Quote>> fetchQuotes({
    required List<Instrument> instruments,
    required String token,
  });
}

abstract interface class MarketDataRouter {
  MarketDataProvider providerFor(MarketRegion region);
}

class CompositeMarketDataProvider implements MarketDataRouter {
  const CompositeMarketDataProvider({
    required this.unitedStates,
    required this.mexico,
  });

  final MarketDataProvider unitedStates;
  final MarketDataProvider mexico;

  @override
  MarketDataProvider providerFor(MarketRegion region) => switch (region) {
    MarketRegion.unitedStates => unitedStates,
    MarketRegion.mexico => mexico,
  };
}
