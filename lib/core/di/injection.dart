import 'package:dio/dio.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/logger/logger_service.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/network/dio_client.dart';
import 'package:drop_volley/core/network/interceptors/logging_interceptor.dart';
import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:drop_volley/core/storage/app_hive_storage.dart';
import 'package:drop_volley/core/storage/app_storage.dart';
import 'package:drop_volley/core/storage/hive_storage_service.dart';
import 'package:drop_volley/core/storage/shared_preferences_storage.dart';
import 'package:drop_volley/features/splash/data/datasources/startup_local_datasource.dart';
import 'package:drop_volley/features/splash/data/repositories/startup_repository_impl.dart';
import 'package:drop_volley/features/splash/domain/repositories/startup_repository.dart';
import 'package:drop_volley/features/splash/domain/usecases/initialize_app_usecase.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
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

  getIt
    ..registerLazySingleton<AppLogger>(LoggerService.new)
    ..registerSingleton<SharedPreferences>(preferences)
    ..registerLazySingleton<AppStorage>(() => SharedPreferencesStorage(getIt<SharedPreferences>()))
    ..registerLazySingleton<SettingsCubit>(() => SettingsCubit(storage: getIt<AppStorage>()))
    ..registerLazySingletonAsync<AppHiveStorage>(() async {
      final hiveService = HiveStorageService(logger: getIt<AppLogger>());
      await hiveService.init();
      return hiveService;
    })
    ..registerLazySingleton<Dio>(() {
      final dio = Dio();
      dio.interceptors.addAll([LoggingInterceptor(logger: getIt<AppLogger>())]);
      return dio;
    })
    ..registerLazySingleton<ApiClient>(() => DioClient(getIt<Dio>()))
    ..registerLazySingleton(StartupLocalDatasource.new)
    ..registerLazySingleton<StartupRepository>(() => StartupRepositoryImpl(getIt()))
    ..registerLazySingleton(() => InitializeAppUsecase(getIt()))
    ..registerFactory(() => SplashBloc(getIt()));
}
