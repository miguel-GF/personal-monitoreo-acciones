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

  // DataBursatil filters `letra` by issuer. Nu Holdings is issuer NU with
  // series N; the combined provider symbol is NUN and is built from the
  // response after the search.
  static const _mexicoSearchAliases = <String, String>{'NUN': 'NU'};

  @override
  String get id => 'data_bursatil';

  @override
  Future<void> validateCredential(String token) async {
    await _request('/v2/creditos', {'token': token});
  }

  @override
  Future<List<SymbolMatch>> searchSymbols(String query, String token) async {
    if (query.trim().isEmpty) return const [];
    final normalizedQuery = query.trim().toUpperCase();
    final searchTerm = _mexicoSearchAliases[normalizedQuery] ?? normalizedQuery;
    Object? raw;
    try {
      raw = await _request('/v2/emisoras', {
        'token': token,
        'letra': searchTerm,
        'mercado': 'local,global',
      });
    } on MarketDataException catch (error) {
      if (!_isIssuerProcessingError(error)) rethrow;
      raw = await _request('/v2/emisoras', {
        'token': token,
        'letra': searchTerm,
      });
    }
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
        : const <dynamic>[];
    if (source.isNotEmpty) {
      return source
          .map(mapValue)
          .map(_matchFromRecord)
          .where((item) => item.symbol.isNotEmpty)
          .toList(growable: false);
    }

    final matches = <SymbolMatch>[];
    for (final issuerEntry in root.entries) {
      final issuer = issuerEntry.key.trim();
      final issuerData = mapValue(issuerEntry.value);
      if (issuer.isEmpty || issuerData.isEmpty) continue;
      if (_isIssuerRecord(issuerData)) {
        final match = _matchFromRecord(issuerData, fallbackSymbol: issuer);
        if (match.symbol.isNotEmpty) matches.add(match);
        continue;
      }
      for (final seriesEntry in issuerData.entries) {
        final detail = mapValue(seriesEntry.value);
        if (detail.isEmpty) continue;
        final match = _matchFromRecord(
          detail,
          fallbackSymbol: _joinIssuerSeries(issuer, seriesEntry.key),
        );
        if (match.symbol.isNotEmpty) matches.add(match);
      }
    }
    return matches;
  }

  SymbolMatch _matchFromRecord(
    Map<String, dynamic> item, {
    String fallbackSymbol = '',
  }) {
    final symbol =
        (item['emisora_serie'] ??
                item['ticker'] ??
                item['symbol'] ??
                item['clave'] ??
                fallbackSymbol)
            .toString()
            .trim();
    return SymbolMatch(
      symbol: symbol,
      providerSymbol: symbol,
      name: (item['razon_social'] ?? item['nombre'] ?? symbol).toString(),
      exchange: (item['bolsa'] ?? 'BMV').toString(),
      currency: (item['divisa'] ?? 'MXN').toString(),
      region: MarketRegion.mexico,
    );
  }

  bool _isIssuerRecord(Map<String, dynamic> value) => value.keys.any(
    (key) =>
        key == 'razon_social' ||
        key == 'nombre' ||
        key == 'emisora_serie' ||
        key == 'ticker' ||
        key == 'symbol',
  );

  String _joinIssuerSeries(String issuer, String series) {
    final normalizedSeries = series.trim();
    if (normalizedSeries.isEmpty) return issuer;
    if (normalizedSeries.startsWith(issuer)) return normalizedSeries;
    return '$issuer$normalizedSeries';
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
        if (status == 'error' || _hasError(root)) {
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
    final message = _errorMessage(body);
    final normalized = message.toLowerCase();
    final kind = normalized.contains('token')
        ? ProviderErrorKind.invalidCredentials
        : normalized.contains('credito') ||
              normalized.contains('crédito') ||
              normalized.contains('limite') ||
              normalized.contains('límite')
        ? ProviderErrorKind.quotaExhausted
        : ProviderErrorKind.unavailable;
    return MarketDataException(kind, message);
  }

  bool _hasError(Map<String, dynamic> body) =>
      body.keys.any((key) => key.toLowerCase() == 'error');

  bool _isIssuerProcessingError(MarketDataException error) =>
      error.kind == ProviderErrorKind.unavailable &&
      error.message.toLowerCase().contains('procesar las emisoras');

  String _errorMessage(Map<String, dynamic> body) {
    for (final entry in body.entries) {
      final key = entry.key.toLowerCase();
      if (key != 'message' && key != 'error' && key != 'mensaje') continue;
      final message = _stringifyError(entry.value);
      if (message.isNotEmpty) return message;
    }
    return 'DataBursatil no esta disponible.';
  }

  String _stringifyError(Object? value) {
    if (value is String) return value;
    if (value is List) {
      return value
          .map(_stringifyError)
          .where((item) => item.isNotEmpty)
          .join(' ');
    }
    if (value is Map) {
      return value.entries
          .map(
            (entry) => '${entry.key}: ${_stringifyError(entry.value)}'.trim(),
          )
          .where((item) => item.isNotEmpty)
          .join(' ');
    }
    return value?.toString() ?? '';
  }
}
