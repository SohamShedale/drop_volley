import 'package:drop_volley/core/storage/app_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Centralized storage responsible for persisting small amounts of simple data
/// like [theme], [language], etc.
final class SharedPreferencesStorage implements AppStorage {
  const SharedPreferencesStorage(this._preferences);

  final SharedPreferences _preferences;

  @override
  Future<void> writeString(String key, String value) async {
    await _preferences.setString(key, value);
  }

  @override
  Future<void> writeBool(String key, bool value) async {
    await _preferences.setBool(key, value);
  }

  @override
  Future<void> writeInt(String key, int value) async {
    await _preferences.setInt(key, value);
  }

  @override
  Future<void> writeDouble(String key, double value) async {
    await _preferences.setDouble(key, value);
  }

  @override
  String? readString(String key) => _preferences.getString(key);

  @override
  bool? readBool(String key) => _preferences.getBool(key);

  @override
  int? readInt(String key) => _preferences.getInt(key);

  @override
  double? readDouble(String key) => _preferences.getDouble(key);

  @override
  Future<void> remove(String key) async {
    await _preferences.remove(key);
  }

  @override
  Future<void> clear() async {
    await _preferences.clear();
  }
}
