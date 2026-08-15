import 'package:flutter_test/flutter_test.dart';
import 'package:monitoreoacciones/infrastructure/market_calendar.dart';
import 'package:timezone/data/latest.dart' as timezone_data;

void main() {
  const calendar = MarketCalendar();

  setUpAll(timezone_data.initializeTimeZones);

  test('detecta una sesión regular en ambos mercados', () {
    final duringSession = DateTime.utc(2026, 8, 17, 15);

    expect(calendar.isUnitedStatesOpen(duringSession), isTrue);
    expect(calendar.isMexicoOpen(duringSession), isTrue);
    expect(calendar.isAnyMarketOpen(duringSession), isTrue);
  });

  test('cierra fines de semana y feriados observados', () {
    expect(calendar.isAnyMarketOpen(DateTime.utc(2026, 8, 15, 15)), isFalse);
    expect(
      calendar.isUnitedStatesOpen(DateTime.utc(2026, 7, 3, 15)),
      isFalse,
    );
  });

  test('reconoce el periodo posterior al cierre', () {
    expect(
      calendar.areMarketsClosedAfterSession(DateTime.utc(2026, 8, 17, 21)),
      isTrue,
    );
  });
}
