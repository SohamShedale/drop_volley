import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/logger/logger_service.dart';
import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:drop_volley/core/storage/app_hive_storage.dart';
import 'package:drop_volley/core/storage/app_storage.dart';
import 'package:drop_volley/core/storage/hive_storage_service.dart';
import 'package:drop_volley/core/storage/shared_preferences_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Global service locator instance for dependency injection across the app.
final GetIt getIt = GetIt.instance;

/// Registers all core singletons, cubit, repositories, and services with [getIt]
///
/// Must be invoked before [runApp] in `main.dart` to ensure all runtime
/// dependencies are available
Future<void> configureDependencies() async {
  final SharedPreferences preferences = await SharedPreferences.getInstance();
  final hiveSerive = HiveStorageService();
  await hiveSerive.init();

  getIt
    ..registerLazySingleton<AppLogger>(LoggerService.new)
    ..registerSingleton<SharedPreferences>(preferences)
    ..registerLazySingleton<AppStorage>(() => SharedPreferencesStorage(getIt<SharedPreferences>()))
    ..registerLazySingleton<SettingsCubit>(() => SettingsCubit(storage: getIt<AppStorage>()))
    ..registerSingleton<AppHiveStorage>(hiveSerive);
}
