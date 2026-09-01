/// Interface responsible for managing small amounts of data in local storage
///
/// Handles read, write, delete operations locally stored data using SharedPreferences.
abstract interface class AppStorage {
  Future<void> writeString(String key, String value);

  Future<void> writeBool(String key, bool value);

  Future<void> writeInt(String key, int value);

  Future<void> writeDouble(String key, double value);

  String? readString(String key);

  bool? readBool(String key);

  int? readInt(String key);

  double? readDouble(String key);

  Future<void> remove(String key);

  Future<void> clear();
}
