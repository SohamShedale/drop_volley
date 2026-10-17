import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/storage/app_hive_storage.dart';
import 'package:drop_volley/features/following/data/datasource/following_local_datasource.dart';
import 'package:drop_volley/features/following/data/datasource/following_local_datasource_impl.dart';
import 'package:drop_volley/features/following/data/datasource/following_remote_datasource.dart';
import 'package:drop_volley/features/following/data/datasource/following_remote_datasource_impl.dart';
import 'package:drop_volley/features/following/data/repository/following_repository_impl.dart';
import 'package:drop_volley/features/following/domain/repositories/following_repository.dart';
import 'package:drop_volley/features/following/domain/usecases/fetch_all_tours_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/follow_player_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/follow_tour_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/get_following_players_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/get_tour_image_paths_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/get_tour_image_url_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/load_following_preferences_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/unfollow_player_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/unfollow_tour_usecase.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:drop_volley/features/rankings/domain/repositories/rankings_repository.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get_it/get_it.dart';

void registerFollowingDependencies(GetIt getIt) {
  getIt
    // Datasource
    ..registerLazySingleton<FollowingRemoteDatasource>(
      () => FollowingRemoteDatasourceImpl(
        apiClient: getIt<ApiClient>(),
        logger: getIt<AppLogger>(),
        firestore: getIt<FirebaseFirestore>(),
        storage: getIt<FirebaseStorage>(),
      ),
    )
    ..registerLazySingleton<FollowingLocalDatasource>(
      () => FollowingLocalDatasourceImpl(storage: getIt<AppHiveStorage>(), logger: getIt<AppLogger>()),
    )
    // Repositories
    ..registerLazySingleton<FollowingRepository>(
      () => FollowingRepositoryImpl(
        remoteDatasource: getIt<FollowingRemoteDatasource>(),
        localDatasource: getIt<FollowingLocalDatasource>(),
      ),
    )
    // Usecases
    ..registerLazySingleton<FetchAllToursUsecase>(() => FetchAllToursUsecase(getIt<FollowingRepository>()))
    ..registerLazySingleton<GetFollowingPlayersUseCase>(
      () => GetFollowingPlayersUseCase(rankingsRepository: getIt<RankingsRepository>()),
    )
    ..registerLazySingleton<GetTourImagePathsUseCase>(
      () => GetTourImagePathsUseCase(repository: getIt<FollowingRepository>()),
    )
    ..registerLazySingleton<GetTourImageUrlUseCase>(
      () => GetTourImageUrlUseCase(repository: getIt<FollowingRepository>()),
    )
    ..registerLazySingleton<FollowTourUsecase>(() => FollowTourUsecase(getIt<FollowingRepository>()))
    ..registerLazySingleton<UnfollowTourUsecase>(() => UnfollowTourUsecase(getIt<FollowingRepository>()))
    ..registerLazySingleton<FollowPlayerUsecase>(() => FollowPlayerUsecase(getIt<FollowingRepository>()))
    ..registerLazySingleton<UnfollowPlayerUsecase>(() => UnfollowPlayerUsecase(getIt<FollowingRepository>()))
    ..registerLazySingleton<LoadFollowingPreferencesUsecase>(
      () => LoadFollowingPreferencesUsecase(getIt<FollowingRepository>()),
    )
    // BLoC
    ..registerFactory<FollowingBloc>(
      () => FollowingBloc(
        getFollowingPlayersUseCase: getIt<GetFollowingPlayersUseCase>(),
        fetchAllToursUsecase: getIt<FetchAllToursUsecase>(),
        getTourImagePathsUseCase: getIt<GetTourImagePathsUseCase>(),
        getTourImageUrlUseCase: getIt<GetTourImageUrlUseCase>(),
        followTourUsecase: getIt<FollowTourUsecase>(),
        unfollowTourUsecase: getIt<UnfollowTourUsecase>(),
        followPlayerUsecase: getIt<FollowPlayerUsecase>(),
        unfollowPlayerUsecase: getIt<UnfollowPlayerUsecase>(),
        loadFollowingPreferencesUseCase: getIt<LoadFollowingPreferencesUsecase>(),
      ),
    );
}
