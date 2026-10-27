import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/features/guide/data/datasources/guide_remote_datasource.dart';
import 'package:drop_volley/features/guide/data/datasources/guide_remote_datasource_impl.dart';
import 'package:drop_volley/features/guide/data/repositories/guide_repository_impl.dart';
import 'package:drop_volley/features/guide/domain/repositories/guide_repository.dart';
import 'package:drop_volley/features/guide/domain/usecases/fetch_tennis_guide_usecase.dart';
import 'package:drop_volley/features/guide/prsentation/bloc/guide_bloc.dart';
import 'package:get_it/get_it.dart';

void registerGuideDependencies(GetIt getIt) {
  getIt
    ..
    // Datasources
    registerLazySingleton<GuideRemoteDatasource>(
      () => GuideRemoteDatasourceImpl(logger: getIt<AppLogger>(), firestore: getIt<FirebaseFirestore>()),
    )
    // Repositories
    ..registerLazySingleton<GuideRepository>(
      () => GuideRepositoryImpl(remoteDatasource: getIt<GuideRemoteDatasource>()),
    )
    // Usecases
    ..registerLazySingleton<FetchTennisGuideUsecase>(() => FetchTennisGuideUsecase(getIt<GuideRepository>()))
    // BLoC
    ..registerFactory<GuideBloc>(() => GuideBloc(fetchTennisGuideUsecase: getIt<FetchTennisGuideUsecase>()));
}
