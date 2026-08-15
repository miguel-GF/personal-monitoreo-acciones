import 'package:dio/dio.dart';
import 'package:intl/intl.dart';

import '../../domain/market_data_provider.dart';
import '../../domain/models.dart';
import 'provider_parsing.dart';

class DataBursatilProvider implements MarketDataProvider {
  DataBursatilProvider({Dio? dio})
    : _dio = dio ?? Dio(BaseOptions(baseUrl: 'https://api.databursatil.com'));

  final Dio _dio;
  final DateFormat _dateFormat = DateFormat('yyyy-MM-dd');

  @override
  String get id => 'data_bursatil';

  @override
  Future<void> validateCredential(String token) async {
    await _request('/v2/creditos', {'token': token});
  }

  @override
  Future<List<SymbolMatch>> searchSymbols(String query, String token) async {
    if (query.trim().isEmpty) return const [];
    final raw = await _request('/v2/emisoras', {
      'token': token,
      'letra': query.trim().toUpperCase(),
      'mercado': 'local',
    });
    var root = mapValue(payloadFrom(raw).data);
    for (final key in const ['cotizaciones', 'resultado', 'results']) {
      final nested = mapValue(root[key]);
      if (nested.isNotEmpty) {
        root = nested;
        break;
      }
    }
    final source = root.values.length == 1 && root.values.first is List
        ? listValue(root.values.first)
        : root.entries.map((entry) {
            final value = mapValue(entry.value);
            return <String, dynamic>{'symbol': entry.key, ...value};
          }).toList();
    return source
        .map(mapValue)
        .map((item) {
          final symbol =
              (item['emisora_serie'] ??
                      item['ticker'] ??
                      item['symbol'] ??
                      item['clave'] ??
                      '')
                  .toString();
          return SymbolMatch(
            symbol: symbol,
            providerSymbol: symbol,
            name: (item['razon_social'] ?? item['nombre'] ?? symbol).toString(),
            exchange: 'BMV',
            currency: 'MXN',
            region: MarketRegion.mexico,
          );
        })
        .where((item) => item.symbol.isNotEmpty)
        .toList(growable: false);
  }

  @override
  Future<List<DailyBar>> fetchDailyBars({
    required Instrument instrument,
    required DateTime start,
    required DateTime end,
    required String token,
  }) async {
    final raw = await _request('/v2/historicos', {
      'token': token,
      'emisora_serie': instrument.providerSymbol,
      'inicio': _dateFormat.format(start.toUtc()),
      'final': _dateFormat.format(end.toUtc()),
    });
    final data = payloadFrom(raw).data;
    final entries = _datedEntries(data);
    return entries
        .map((entry) {
          final value = entry.value;
          final close = numberValue(
            value['precio'] ?? value['p'] ?? value['close'],
          );
          if (close == null) {
            throw const MarketDataException(
              ProviderErrorKind.malformedResponse,
              'DataBursatil devolvio un cierre invalido.',
            );
          }
          return DailyBar(
            instrumentId: instrument.id,
            date: dailyDate(entry.key),
            close: close,
            turnover: numberValue(value['importe'] ?? value['i']) ?? 0,
          );
        })
        .toList(growable: false)
      ..sort((left, right) => left.date.compareTo(right.date));
  }

  @override
  Future<List<Quote>> fetchQuotes({
    required List<Instrument> instruments,
    required String token,
  }) async {
    if (instruments.isEmpty) return const [];
    final raw = await _request('/v2/cotizaciones', {
      'token': token,
      'emisora_serie': instruments.map((item) => item.providerSymbol).join(','),
      'concepto': 'U,P,A,X,N,C,M,V,O,I',
      'bolsa': 'BMV,BIVA',
    });
    final root = mapValue(payloadFrom(raw).data);
    return instruments
        .map((instrument) {
          var item = mapValue(root[instrument.providerSymbol]);
          if (item.containsKey('BMV') || item.containsKey('BIVA')) {
            final bmv = mapValue(item['BMV']);
            item = bmv.isNotEmpty ? bmv : mapValue(item['BIVA']);
          }
          final price = numberValue(item['u'] ?? item['p']);
          final previous = numberValue(item['a']);
          if (price == null || previous == null) {
            throw MarketDataException(
              ProviderErrorKind.malformedResponse,
              'No fue posible interpretar la cotizacion de ${instrument.symbol}.',
            );
          }
          return Quote(
            instrumentId: instrument.id,
            price: price,
            previousClose: previous,
            changePercent:
                numberValue(item['c']) ?? ((price - previous) / previous * 100),
            asOf: _parseTimestamp(item['f']?.toString()),
            source: 'DataBursatil',
            high: numberValue(item['x']),
            low: numberValue(item['n']),
            volume: numberValue(item['v']),
            turnover: numberValue(item['i']),
            isDelayed: true,
          );
        })
        .toList(growable: false);
  }

  Iterable<MapEntry<String, Map<String, dynamic>>> _datedEntries(Object? data) {
    final root = mapValue(data);
    final nested = root.values.length == 1 && root.values.first is Map
        ? mapValue(root.values.first)
        : root;
    return nested.entries
        .where((entry) {
          return RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(entry.key);
        })
        .map((entry) => MapEntry(entry.key, mapValue(entry.value)));
  }

  DateTime _parseTimestamp(String? value) {
    if (value == null) return DateTime.now().toUtc();
    return DateTime.tryParse(value)?.toUtc() ?? DateTime.now().toUtc();
  }

  Future<Object?> _request(String path, Map<String, Object?> query) async {
    for (var attempt = 0; attempt < 3; attempt++) {
      try {
        final response = await _dio.get<Object?>(path, queryParameters: query);
        final root = mapValue(response.data);
        final status = root['status']?.toString().toLowerCase();
        if (status == 'error' || root.containsKey('error')) {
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
          'No se pudo conectar con DataBursatil.',
          cause: error,
        );
      }
    }
    throw const MarketDataException(
      ProviderErrorKind.unavailable,
      'DataBursatil no esta disponible.',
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
    final message =
        (body['message'] ?? body['error'] ?? 'DataBursatil no esta disponible.')
            .toString();
    final normalized = message.toLowerCase();
    final kind = normalized.contains('token')
        ? ProviderErrorKind.invalidCredentials
        : normalized.contains('credito') || normalized.contains('límite')
        ? ProviderErrorKind.quotaExhausted
        : ProviderErrorKind.unavailable;
    return MarketDataException(kind, message);
  }
}
