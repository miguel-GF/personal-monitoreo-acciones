import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureCredentials {
  SecureCredentials({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  static const twelveDataKey = 'twelve_data_token';
  static const dataBursatilKey = 'data_bursatil_token';

  final FlutterSecureStorage _storage;

  Future<String?> readTwelveData() => _storage.read(key: twelveDataKey);
  Future<String?> readDataBursatil() => _storage.read(key: dataBursatilKey);

  Future<void> saveTwelveData(String value) =>
      _writeOrDelete(twelveDataKey, value);

  Future<void> saveDataBursatil(String value) =>
      _writeOrDelete(dataBursatilKey, value);

  Future<void> _writeOrDelete(String key, String value) async {
    final normalized = value.trim();
    if (normalized.isEmpty) {
      await _storage.delete(key: key);
    } else {
      await _storage.write(key: key, value: normalized);
    }
  }
}
