import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:monitoreoacciones/data/providers/data_bursatil_provider.dart';
import 'package:monitoreoacciones/domain/models.dart';

void main() {
  test('busca en mercado global y conserva emisora y serie', () async {
    final dio = Dio();
    Map<String, dynamic>? query;
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          query = options.queryParameters;
          handler.resolve(
            Response<Object?>(
              requestOptions: options,
              statusCode: 200,
              data: {
                'NU': {
                  'NUN': {'razon_social': 'Nu Holdings Ltd.', 'bolsa': 'BMV'},
                },
              },
            ),
          );
        },
      ),
    );

    final results = await DataBursatilProvider(
      dio: dio,
    ).searchSymbols('Nu Holdings', 'token');

    expect(query?['mercado'], 'local,global');
    expect(results, hasLength(1));
    expect(results.single.symbol, 'NUN');
    expect(results.single.providerSymbol, 'NUN');
    expect(results.single.name, 'Nu Holdings Ltd.');
    expect(results.single.exchange, 'BMV');
  });

  test('traduce el ticker de Nu Holdings al listado mexicano', () async {
    final dio = Dio();
    Map<String, dynamic>? query;
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          query = options.queryParameters;
          handler.resolve(
            Response<Object?>(
              requestOptions: options,
              statusCode: 200,
              data: {
                'NU': {
                  'N': {'razon_social': 'Nu Holdings Ltd.', 'bolsa': 'BMV'},
                },
              },
            ),
          );
        },
      ),
    );

    final results = await DataBursatilProvider(
      dio: dio,
    ).searchSymbols('NU', 'token');

    expect(query?['letra'], 'NU');
    expect(results.single.symbol, 'NUN');
    expect(results.single.exchange, 'BMV');
  });

  test('acepta el simbolo combinado NUN sin enviarlo como emisora', () async {
    final dio = Dio();
    Map<String, dynamic>? query;
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          query = options.queryParameters;
          handler.resolve(
            Response<Object?>(
              requestOptions: options,
              statusCode: 200,
              data: {
                'NU': {
                  'N': {'razon_social': 'Nu Holdings Ltd.', 'bolsa': 'BMV'},
                },
              },
            ),
          );
        },
      ),
    );

    final results = await DataBursatilProvider(
      dio: dio,
    ).searchSymbols('NUN', 'token');

    expect(query?['letra'], 'NU');
    expect(results.single.symbol, 'NUN');
  });

  test('expone el error de token que DataBursatil devuelve anidado', () async {
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.resolve(
            Response<Object?>(
              requestOptions: options,
              statusCode: 400,
              data: {
                'Error': {
                  'token': ['Token inválido'],
                },
              },
            ),
          );
        },
      ),
    );

    final call = DataBursatilProvider(dio: dio).searchSymbols('NUN', 'token');

    await expectLater(
      call,
      throwsA(
        isA<MarketDataException>()
            .having(
              (error) => error.kind,
              'kind',
              ProviderErrorKind.invalidCredentials,
            )
            .having(
              (error) => error.message,
              'message',
              contains('Token inválido'),
            ),
      ),
    );
  });
}
