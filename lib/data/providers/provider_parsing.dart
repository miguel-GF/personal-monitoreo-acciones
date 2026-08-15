import 'dart:convert';

double? numberValue(Object? value) {
  if (value is num) return value.toDouble();
  if (value is String) {
    return double.tryParse(value.replaceAll(',', '').trim());
  }
  return null;
}

Map<String, dynamic> mapValue(Object? value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) {
    return value.map((key, item) => MapEntry(key.toString(), item));
  }
  return const {};
}

List<dynamic> listValue(Object? value) => value is List ? value : const [];

String compactJson(Object? value) => jsonEncode(value);

DateTime dailyDate(String value) {
  final parsed = DateTime.parse(value);
  return DateTime.utc(parsed.year, parsed.month, parsed.day);
}

MarketPayload payloadFrom(Object? responseData) {
  final root = mapValue(responseData);
  final data = root['data'];
  return MarketPayload(
    data: data ?? responseData,
    approximateBytes: utf8.encode(compactJson(responseData)).length,
  );
}

class MarketPayload {
  const MarketPayload({required this.data, required this.approximateBytes});

  final Object? data;
  final int approximateBytes;
}
