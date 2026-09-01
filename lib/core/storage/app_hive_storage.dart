/// Interface responsible for managing big amounts of data in local storage
///
/// Handles read, write, delete operations locally stored data using Hive.
abstract interface class AppHiveStorage {
  Future<void> init();

  Future<void> write({required String boxName, required String key, required Object value});

  Future<Object?> read({required String boxName, required String key});

  Future<void> delete({required String boxName, required String key});

  Future<void> clearBox({required String boxName});
}
