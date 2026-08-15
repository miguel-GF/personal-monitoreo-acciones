import 'package:dio/dio.dart';
import 'package:intl/intl.dart';

import '../../domain/market_data_provider.dart';
import '../../domain/models.dart';
import 'provider_parsing.dart';

class TwelveDataProvider implements MarketDataProvider {
  TwelveDataProvider({Dio? dio})
    : _dio = dio ?? Dio(BaseOptions(baseUrl: 'https://api.twelvedata.com'));

  final Dio _dio;
  final DateFormat _dateFormat = DateFormat('yyyy-MM-dd');

  @override
  String get id => 'twelve_data';

  @override
  Future<void> validateCredential(String token) async {
    await _request('/quote', {'symbol': 'AAPL', 'apikey': token});
  }

  @override
  Future<List<SymbolMatch>> searchSymbols(String query, String token) async {
    if (query.trim().isEmpty) return const [];
    final raw = await _request('/symbol_search', {
      'symbol': query.trim(),
      'outputsize': 20,
      'apikey': token,
    });
    final root = mapValue(raw);
    return listValue(root['data'])
        .map(mapValue)
        .where((item) {
          final country = item['country']?.toString().toLowerCase();
          return country == 'united states' ||
              country == 'usa' ||
              country == 'us';
        })
        .map(
          (item) => SymbolMatch(
            symbol: item['symbol']?.toString() ?? '',
            providerSymbol: item['symbol']?.toString() ?? '',
            name:
                item['instrument_name']?.toString() ??
                item['symbol']?.toString() ??
                '',
            exchange: item['exchange']?.toString() ?? 'US',
            currency: item['currency']?.toString() ?? 'USD',
            region: MarketRegion.unitedStates,
          ),
        )
        .where((match) => match.symbol.isNotEmpty)
        .toList(growable: false);
  }

  @override
  Future<List<DailyBar>> fetchDailyBars({
    required Instrument instrument,
    required DateTime start,
    required DateTime end,
    required String token,
  }) async {
    final raw = await _request('/time_series', {
      'symbol': instrument.providerSymbol,
      'interval': '1day',
      'start_date': _dateFormat.format(start.toUtc()),
      'end_date': _dateFormat.format(end.toUtc()),
      'order': 'ASC',
      'outputsize': 5000,
      'apikey': token,
    });
    final values = listValue(mapValue(raw)['values']);
    return values
        .map(mapValue)
        .map((item) {
          final close = numberValue(item['close']);
          if (close == null) {
            throw const MarketDataException(
              ProviderErrorKind.malformedResponse,
              'Twelve Data devolvio un cierre invalido.',
            );
          }
          final volume = numberValue(item['volume']);
          return DailyBar(
            instrumentId: instrument.id,
            date: dailyDate(item['datetime'].toString()),
            open: numberValue(item['open']),
            high: numberValue(item['high']),
            low: numberValue(item['low']),
            close: close,
            volume: volume,
            turnover: close * (volume ?? 0),
          );
        })
        .toList(growable: false);
  }

  @override
  Future<List<Quote>> fetchQuotes({
    required List<Instrument> instruments,
    required String token,
  }) async {
    if (instruments.isEmpty) return const [];
    final raw = await _request('/quote', {
      'symbol': instruments.map((item) => item.providerSymbol).join(','),
      'apikey': token,
    });
    final root = mapValue(raw);
    return instruments
        .map((instrument) {
          final item = instruments.length == 1
              ? root
              : mapValue(root[instrument.providerSymbol]);
          final price =
              numberValue(item['close']) ?? numberValue(item['price']);
          final previous = numberValue(item['previous_close']);
          if (price == null || previous == null) {
            throw MarketDataException(
              ProviderErrorKind.malformedResponse,
              'No fue posible interpretar la cotizacion de ${instrument.symbol}.',
            );
          }
          final volume = numberValue(item['volume']);
          return Quote(
            instrumentId: instrument.id,
            price: price,
            previousClose: previous,
            changePercent:
                numberValue(item['percent_change']) ??
                ((price - previous) / previous * 100),
            asOf: _parseTimestamp(item),
            source: 'Twelve Data',
            high: numberValue(item['high']),
            low: numberValue(item['low']),
            volume: volume,
            turnover: volume == null ? null : price * volume,
          );
        })
        .toList(growable: false);
  }

  DateTime _parseTimestamp(Map<String, dynamic> item) {
    final unixSeconds = numberValue(item['timestamp']);
    if (unixSeconds != null && unixSeconds > 0) {
      return DateTime.fromMillisecondsSinceEpoch(
        (unixSeconds * 1000).round(),
        isUtc: true,
      );
    }
    final value = item['datetime']?.toString();
    if (value == null) return DateTime.now().toUtc();
    return DateTime.tryParse(value)?.toUtc() ?? DateTime.now().toUtc();
  }

  Future<Object?> _request(String path, Map<String, Object?> query) async {
    for (var attempt = 0; attempt < 3; attempt++) {
      try {
        final response = await _dio.get<Object?>(path, queryParameters: query);
        final root = mapValue(response.data);
        if (root['status'] == 'error' ||
            (root.containsKey('code') && root.containsKey('message'))) {
          throw _apiError(root);
        }
        return response.data;
      } on MarketDataException {
        rethrow;
      } on DioException catch (error) {
        final status = error.response?.statusCode;
        if (_isRetryable(error, status) && attempt < 2) {
          await Future<void>.delayed(
            Duration(milliseconds: 300 * (attempt + 1)),
          );
          continue;
        }
        final body = mapValue(error.response?.data);
        if (body.isNotEmpty) throw _apiError(body);
        throw MarketDataException(
          ProviderErrorKind.network,
          'No se pudo conectar con Twelve Data.',
          cause: error,
        );
      }
    }
    throw const MarketDataException(
      ProviderErrorKind.unavailable,
      'Twelve Data no esta disponible.',
    );
  }

  bool _isRetryable(DioException error, int? status) {
    if (status != null && status >= 500) return true;
    return switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.connectionError ||
      DioExceptionType.unknown => true,
      _ => false,
    };
  }

  MarketDataException _apiError(Map<String, dynamic> body) {
    final code = int.tryParse(body['code']?.toString() ?? '');
    final message =
        body['message']?.toString() ?? 'Twelve Data no esta disponible.';
    final kind = switch (code) {
      401 => ProviderErrorKind.invalidCredentials,
      404 => ProviderErrorKind.invalidSymbol,
      429 => ProviderErrorKind.quotaExhausted,
      _ => ProviderErrorKind.unavailable,
    };
    return MarketDataException(kind, message);
  }
}
