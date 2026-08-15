import 'package:timezone/timezone.dart' as timezone;

class MarketCalendar {
  const MarketCalendar();

  bool isAnyMarketOpen(DateTime utc) =>
      isUnitedStatesOpen(utc) || isMexicoOpen(utc);

  bool isUnitedStatesOpen(DateTime utc) {
    final local = timezone.TZDateTime.from(
      utc,
      timezone.getLocation('America/New_York'),
    );
    return _isWeekday(local) &&
        !_isUnitedStatesHoliday(local) &&
        _withinMinutes(local, 9 * 60 + 30, 16 * 60);
  }

  bool isMexicoOpen(DateTime utc) {
    final local = timezone.TZDateTime.from(
      utc,
      timezone.getLocation('America/Mexico_City'),
    );
    return _isWeekday(local) &&
        !_isMexicoHoliday(local) &&
        _withinMinutes(local, 7 * 60 + 30, 14 * 60);
  }

  bool areMarketsClosedAfterSession(DateTime utc) {
    final newYork = timezone.TZDateTime.from(
      utc,
      timezone.getLocation('America/New_York'),
    );
    final mexico = timezone.TZDateTime.from(
      utc,
      timezone.getLocation('America/Mexico_City'),
    );
    if (!_isWeekday(newYork) && !_isWeekday(mexico)) return false;
    return newYork.hour * 60 + newYork.minute > 16 * 60 + 15 &&
        mexico.hour * 60 + mexico.minute > 14 * 60 + 15;
  }

  bool _withinMinutes(timezone.TZDateTime date, int start, int end) {
    final minute = date.hour * 60 + date.minute;
    return minute >= start && minute <= end;
  }

  bool _isWeekday(DateTime date) =>
      date.weekday != DateTime.saturday && date.weekday != DateTime.sunday;

  bool _isUnitedStatesHoliday(DateTime date) {
    final year = date.year;
    final easter = _easterSunday(year);
    final holidays = <DateTime>[
      _observed(DateTime(year, 1, 1)),
      _observed(DateTime(year + 1, 1, 1)),
      _nthWeekday(year, 1, DateTime.monday, 3),
      _nthWeekday(year, 2, DateTime.monday, 3),
      easter.subtract(const Duration(days: 2)),
      _lastWeekday(year, 5, DateTime.monday),
      _observed(DateTime(year, 6, 19)),
      _observed(DateTime(year, 7, 4)),
      _nthWeekday(year, 9, DateTime.monday, 1),
      _nthWeekday(year, 11, DateTime.thursday, 4),
      _observed(DateTime(year, 12, 25)),
    ];
    return holidays.any((holiday) => _sameDay(date, holiday));
  }

  bool _isMexicoHoliday(DateTime date) {
    final year = date.year;
    final easter = _easterSunday(year);
    final holidays = <DateTime>[
      DateTime(year, 1, 1),
      _nthWeekday(year, 2, DateTime.monday, 1),
      _nthWeekday(year, 3, DateTime.monday, 3),
      easter.subtract(const Duration(days: 3)),
      easter.subtract(const Duration(days: 2)),
      DateTime(year, 5, 1),
      DateTime(year, 9, 16),
      DateTime(year, 11, 2),
      _nthWeekday(year, 11, DateTime.monday, 3),
      DateTime(year, 12, 12),
      DateTime(year, 12, 25),
    ];
    return holidays.any((holiday) => _sameDay(date, holiday));
  }

  DateTime _observed(DateTime date) => switch (date.weekday) {
    DateTime.saturday => date.subtract(const Duration(days: 1)),
    DateTime.sunday => date.add(const Duration(days: 1)),
    _ => date,
  };

  DateTime _nthWeekday(int year, int month, int weekday, int occurrence) {
    final first = DateTime(year, month);
    final offset = (weekday - first.weekday + 7) % 7;
    return DateTime(year, month, 1 + offset + (occurrence - 1) * 7);
  }

  DateTime _lastWeekday(int year, int month, int weekday) {
    final last = DateTime(year, month + 1, 0);
    final offset = (last.weekday - weekday + 7) % 7;
    return DateTime(year, month, last.day - offset);
  }

  DateTime _easterSunday(int year) {
    final a = year % 19;
    final b = year ~/ 100;
    final c = year % 100;
    final d = b ~/ 4;
    final e = b % 4;
    final f = (b + 8) ~/ 25;
    final g = (b - f + 1) ~/ 3;
    final h = (19 * a + b - d - g + 15) % 30;
    final i = c ~/ 4;
    final k = c % 4;
    final l = (32 + 2 * e + 2 * i - h - k) % 7;
    final m = (a + 11 * h + 22 * l) ~/ 451;
    final month = (h + l - 7 * m + 114) ~/ 31;
    final day = (h + l - 7 * m + 114) % 31 + 1;
    return DateTime(year, month, day);
  }

  bool _sameDay(DateTime left, DateTime right) =>
      left.year == right.year &&
      left.month == right.month &&
      left.day == right.day;
}
