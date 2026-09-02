import 'package:drop_volley/core/storage/app_hive_storage.dart';
import 'package:drop_volley/core/storage/hive_boxes.dart';
import 'package:flutter/foundation.dart'; // Used for debug logs/print operations
import 'package:hive_ce/hive.dart';
import 'package:path_provider/path_provider.dart';

/// Centalized storage responsible for persisting big amounts of data
class HiveStorageService implements AppHiveStorage {
  // TODO: Replace debugPrint with logger
  @override
  Future<void> init() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      Hive.init(directory.path);

      // Pre-initialize primary core modules to ensure fast UI loading times
      await Future.wait([Hive.openBox<dynamic>(HiveBoxes.fixtures)]);
    } catch (e, stackTrace) {
      debugPrint('Hive Initialization Failure: $e\n$stackTrace');
      rethrow; // Crucial to rethrow so main.dart knows registration failed
    }
  }

  /// Internal central safeguard ensuring a box is safely open before any operations.
  /// This prevents runtime execution race conditions across async threads.
  Future<Box<dynamic>> _getOpenBox(String boxName) async {
    try {
      if (!Hive.isBoxOpen(boxName)) {
        return await Hive.openBox<dynamic>(boxName);
      }
      return Hive.box<dynamic>(boxName);
    } catch (e) {
      debugPrint('Failed to open or resolve Hive box "$boxName": $e');
      rethrow;
    }
  }

  @override
  Future<void> write({required String boxName, required String key, required Object value}) async {
    try {
      final box = await _getOpenBox(boxName);
      await box.put(key, value);
    } catch (e) {
      debugPrint('Hive Write Error [Box: $boxName, Key: $key]: $e');
      rethrow;
    }
  }

  @override
  Future<Object?> read({required String boxName, required String key}) async {
    try {
      final box = await _getOpenBox(boxName);
      return box.get(key) as Object?;
    } catch (e) {
      debugPrint('Hive Read Error [Box: $boxName, Key: $key]: $e');
      return null;
    }
  }

  @override
  Future<void> delete({required String boxName, required String key}) async {
    try {
      final box = await _getOpenBox(boxName);
      await box.delete(key);
    } catch (e) {
      debugPrint('Hive Delete Error [Box: $boxName, Key: $key]: $e');
      rethrow;
    }
  }

  @override
  Future<void> clearBox({required String boxName}) async {
    try {
      final box = await _getOpenBox(boxName);
      await box.clear();
    } catch (e) {
      debugPrint('Hive Clear Error [Box: $boxName]: $e');
      rethrow;
    }
  }
}
