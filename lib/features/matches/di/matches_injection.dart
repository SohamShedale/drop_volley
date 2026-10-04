import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/services/remote_config_service.dart';
import 'package:drop_volley/core/storage/app_hive_storage.dart';
import 'package:drop_volley/features/matches/data/datasource/live_matches_datasource.dart';
import 'package:drop_volley/features/matches/data/datasource/live_matches_datasource_impl.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_local_datasource.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_local_datasource_impl.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_remote_datasource.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_remote_datasource_impl.dart';
import 'package:drop_volley/features/matches/data/repository/live_matches_repository_impl.dart';
import 'package:drop_volley/features/matches/data/repository/matches_repository_impl.dart';
import 'package:drop_volley/features/matches/domain/repositories/live_matches_repository.dart';
import 'package:drop_volley/features/matches/domain/repositories/matches_repository.dart';
import 'package:drop_volley/features/matches/domain/usecases/connect_live_matches_usecase.dart';
import 'package:drop_volley/features/matches/domain/usecases/disconnect_live_matches_usecase.dart';
import 'package:drop_volley/features/matches/domain/usecases/fetch_fixtures_usecase.dart';
import 'package:drop_volley/features/matches/domain/usecases/seed_live_fixtures_usecase.dart';
import 'package:drop_volley/features/matches/domain/usecases/watch_live_fixtures_usecase.dart';
import 'package:drop_volley/features/matches/domain/usecases/watch_match_usecase.dart';
import 'package:drop_volley/features/matches/presentation/bloc/date_filter/date_selection_bloc.dart';
import 'package:drop_volley/features/matches/presentation/bloc/fixtures/fixtures_bloc.dart';
import 'package:drop_volley/features/matches/presentation/bloc/match_details/match_details_bloc.dart';
import 'package:drop_volley/features/matches/presentation/cubit/live_cubit.dart';
import 'package:get_it/get_it.dart';

void registerMatchesDependencies(GetIt getIt) {
  getIt
    // Data
    ..registerLazySingleton<MatchesRemoteDatasource>(
      () => MatchesRemoteDatasourceImpl(apiClient: getIt<ApiClient>(), logger: getIt<AppLogger>()),
    )
    ..registerLazySingleton<MatchesLocalDatasource>(() => MatchesLocalDatasourceImpl(getIt<AppHiveStorage>()))
    ..registerLazySingleton<LiveMatchesDatasource>(
      () => LiveMatchesDatasourceImpl(logger: getIt<AppLogger>(), remoteConfigService: getIt<RemoteConfigService>()),
    )
    // Repositories
    ..registerLazySingleton<LiveMatchesRepository>(
      () => LiveMatchesRepositoryImpl(datasource: getIt<LiveMatchesDatasource>()),
    )
    ..registerLazySingleton<MatchesRepository>(
      () => MatchesRepositoryImpl(
        remoteDatasource: getIt<MatchesRemoteDatasource>(),
        localDatasource: getIt<MatchesLocalDatasource>(),
        liveMatchesRepository: getIt<LiveMatchesRepository>(),
      ),
    )
    // Usecase
    ..registerLazySingleton<FetchFixturesUsecase>(() => FetchFixturesUsecase(getIt<MatchesRepository>()))
    ..registerLazySingleton<ConnectLiveMatchesUsecase>(() => ConnectLiveMatchesUsecase(getIt<MatchesRepository>()))
    ..registerLazySingleton<WatchLiveFixturesUsecase>(() => WatchLiveFixturesUsecase(getIt<MatchesRepository>()))
    ..registerLazySingleton<WatchMatchUsecase>(() => WatchMatchUsecase(getIt<MatchesRepository>()))
    ..registerLazySingleton<DisconnectLiveMatchesUsecase>(
      () => DisconnectLiveMatchesUsecase(getIt<MatchesRepository>()),
    )
    ..registerLazySingleton<SeedLiveFixturesUsecase>(() => SeedLiveFixturesUsecase(getIt<MatchesRepository>()))
    // BLoC
    ..registerFactory<DateSelectionBloc>(() => DateSelectionBloc())
    ..registerFactory<FixturesBloc>(
      () => FixturesBloc(
        fetchFixturesUsecase: getIt<FetchFixturesUsecase>(),
        connectLiveMatchesUsecase: getIt<ConnectLiveMatchesUsecase>(),
        watchLiveFixturesUsecase: getIt<WatchLiveFixturesUsecase>(),
        disconnectLiveMatchesUsecase: getIt<DisconnectLiveMatchesUsecase>(),
        seedLiveFixturesUsecase: getIt<SeedLiveFixturesUsecase>(),
      )..add(FetchFixtures(dateTime: DateTime.now())),
    )
    ..registerFactory(() => MatchDetailsBloc(getIt<WatchMatchUsecase>()))
    ..registerFactory<LiveCubit>(() => LiveCubit());
}
