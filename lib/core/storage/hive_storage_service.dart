import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/storage/app_hive_storage.dart';
import 'package:drop_volley/core/storage/hive_boxes.dart';
import 'package:hive_ce/hive.dart';
import 'package:path_provider/path_provider.dart';

/// Centalized storage responsible for persisting big amounts of data
class HiveStorageService implements AppHiveStorage {
  const HiveStorageService({required this._logger});

  final AppLogger _logger;
  @override
  Future<void> init() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      Hive.init(directory.path);

      // Pre-initialize primary core modules to ensure fast UI loading times
      await Future.wait([
        Hive.openBox<dynamic>(HiveBoxes.fixtures),
        Hive.openBox<dynamic>(HiveBoxes.rankings),
        Hive.openBox<dynamic>(HiveBoxes.tours),
      ]);
      _logger.info('Hive Initialization Success');
    } catch (e, stackTrace) {
      _logger.error('Hive Initialization Failure', error: e, stackTrace: stackTrace);
      rethrow; // Crucial to rethrow so main.dart knows registration failed
    }
  }

  /// Internal central safeguard ensuring a box is safely open before any operations.
  /// This prevents runtime execution race conditions across async threads.
  @override
  Future<Box<dynamic>> getOpenBox(String boxName) async {
    try {
      if (!Hive.isBoxOpen(boxName)) {
        return await Hive.openBox<dynamic>(boxName);
      }
      return Hive.box<dynamic>(boxName);
    } catch (e) {
      _logger.error('Failed to open or resolve Hive box "$boxName"', error: e);
      rethrow;
    }
  }

  @override
  Future<void> write<T>({required String boxName, required String key, required T value}) async {
    try {
      final box = await getOpenBox(boxName);
      await box.put(key, value);
      _logger.info('Hive Write Operation Success: [Box: $boxName, Key: $key]');
    } catch (e) {
      _logger.error('Hive Write Error: [Box: $boxName, Key: $key]', error: e);
      rethrow;
    }
  }

  @override
  Future<T?> read<T>({required String boxName, required String key}) async {
    try {
      final box = await getOpenBox(boxName);
      _logger.info('Hive Read Operation Success: [Box: $boxName, Key: $key]');
      return box.get(key) as T?;
    } catch (e) {
      _logger.error('Hive Read Error: [Box: $boxName, Key: $key]', error: e);
      return null;
    }
  }

  @override
  Future<void> delete({required String boxName, required String key}) async {
    try {
      final box = await getOpenBox(boxName);
      await box.delete(key);
      _logger.info('Hive Delete Operation Success: [Box: $boxName, Key: $key]');
    } catch (e) {
      _logger.error('Hive Delete Error: [Box: $boxName, Key: $key]', error: e);
      rethrow;
    }
  }

  @override
  Future<void> clearBox({required String boxName}) async {
    try {
      final box = await getOpenBox(boxName);
      await box.clear();
      _logger.info('Hive Clear Operation Success: [Box: $boxName]');
    } catch (e) {
      _logger.error('Hive Clear Error: [Box: $boxName]', error: e);
      rethrow;
    }
  }
}
