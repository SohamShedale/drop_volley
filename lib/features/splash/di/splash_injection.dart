import 'package:drop_volley/features/splash/data/datasources/startup_local_datasource.dart';
import 'package:drop_volley/features/splash/data/repositories/startup_repository_impl.dart';
import 'package:drop_volley/features/splash/domain/repositories/startup_repository.dart';
import 'package:drop_volley/features/splash/domain/usecases/initialize_app_usecase.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:get_it/get_it.dart';

void registerSplashDependencies(GetIt getIt) {
  getIt
    ..registerLazySingleton(StartupLocalDatasource.new)
    ..registerLazySingleton<StartupRepository>(() => StartupRepositoryImpl(getIt()))
    ..registerLazySingleton(() => InitializeAppUsecase(getIt()))
    ..registerFactory(() => SplashBloc(getIt()));
}
