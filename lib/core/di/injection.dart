import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/logger/logger_service.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/network/dio_client.dart';
import 'package:drop_volley/core/network/interceptors/api_key_interceptor.dart';
import 'package:drop_volley/core/network/interceptors/logging_interceptor.dart';
import 'package:drop_volley/core/services/remote_config_service.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:drop_volley/core/storage/app_hive_storage.dart';
import 'package:drop_volley/core/storage/app_storage.dart';
import 'package:drop_volley/core/storage/hive_storage_service.dart';
import 'package:drop_volley/core/storage/shared_preferences_storage.dart';
import 'package:drop_volley/core/widgets/app_snackbar.dart';
import 'package:drop_volley/features/auth/di/auth_injection.dart';
import 'package:drop_volley/features/following/di/following_injection.dart';
import 'package:drop_volley/features/guide/data/di/guide_injection.dart';
import 'package:drop_volley/features/matches/di/matches_injection.dart';
import 'package:drop_volley/features/player-profile/di/player_profile_injection.dart';
import 'package:drop_volley/features/rankings/di/rankings_injection.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Global service locator instance for dependency injection across the app.
final GetIt getIt = GetIt.instance;

/// Registers all core singletons, cubit, repositories, and services with [getIt]
///
/// Must be invoked before [runApp] in `main.dart` to ensure all runtime
/// dependencies are available
Future<void> configureDependencies() async {
  await _registerCore();
  getIt.registerSingleton<SplashBloc>(SplashBloc());
  registerAuthDependencies(getIt);
  registerMatchesDependencies(getIt);
  registerRankingsDependencies(getIt);
  registerFollowingDependencies(getIt);
  registerGuideDependencies(getIt);
  registerPlayerProfileDependencies(getIt);
}

Future<void> _registerCore() async {
  final SharedPreferences preferences = await SharedPreferences.getInstance();

  final logger = LoggerService();
  getIt.registerSingleton<AppLogger>(logger);

  // Initialize Hive storage upfront
  final hiveService = HiveStorageService(logger: logger);
  await hiveService.init();

  getIt
    ..registerSingleton<AppHiveStorage>(hiveService)
    ..registerLazySingleton<SnackbarService>(AppSnackbar.new)
    ..registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance)
    ..registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance)
    ..registerLazySingleton<FirebaseStorage>(() => FirebaseStorage.instance)
    ..registerLazySingleton<FirebaseRemoteConfig>(() => FirebaseRemoteConfig.instance)
    ..registerLazySingleton<RemoteConfigService>(
      () => RemoteConfigServiceImpl(getIt<FirebaseRemoteConfig>(), getIt<AppLogger>()),
    )
    ..registerSingleton<SharedPreferences>(preferences)
    ..registerLazySingleton<AppStorage>(() => SharedPreferencesStorage(getIt<SharedPreferences>()))
    ..registerLazySingleton<SettingsCubit>(() => SettingsCubit(storage: getIt<AppStorage>()))
    ..registerLazySingleton<Dio>(() {
      final dio = Dio();
      dio.interceptors.addAll([
        LoggingInterceptor(logger: getIt<AppLogger>()),
        ApiKeyInterceptor(getIt<RemoteConfigService>()),
      ]);
      return dio;
    })
    ..registerLazySingleton<ApiClient>(() => DioClient(getIt<Dio>()));
}
