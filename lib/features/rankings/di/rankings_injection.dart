import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/storage/app_hive_storage.dart';
import 'package:drop_volley/features/rankings/data/datasource/rankings_local_datasource.dart';
import 'package:drop_volley/features/rankings/data/datasource/rankings_local_datasource_impl.dart';
import 'package:drop_volley/features/rankings/data/datasource/rankings_remote_datasource.dart';
import 'package:drop_volley/features/rankings/data/datasource/rankings_remote_datasource_impl.dart';
import 'package:drop_volley/features/rankings/data/repositories/rankings_repository_impl.dart';
import 'package:drop_volley/features/rankings/domain/repositories/rankings_repository.dart';
import 'package:drop_volley/features/rankings/domain/usecases/fetch_rankings_usecase.dart';
import 'package:drop_volley/features/rankings/presentation/bloc/rankings_bloc.dart';
import 'package:get_it/get_it.dart';

void registerRankingsDependencies(GetIt getIt) {
  getIt
    // Datasource
    ..registerLazySingleton<RankingsLocalDatasource>(
      () => RankingsLocalDatasourceImpl(storage: getIt<AppHiveStorage>(), logger: getIt<AppLogger>()),
    )
    ..registerLazySingleton<RankingsRemoteDatasource>(
      () => RankingsRemoteDatasourceImpl(logger: getIt<AppLogger>(), apiClient: getIt<ApiClient>()),
    )
    // Repositories
    ..registerLazySingleton<RankingsRepository>(
      () => RankingsRepositoryImpl(
        remoteDatasource: getIt<RankingsRemoteDatasource>(),
        localDatasource: getIt<RankingsLocalDatasource>(),
      ),
    )
    // Usecase
    ..registerLazySingleton<FetchRankingsUsecase>(() => FetchRankingsUsecase(getIt<RankingsRepository>()))
    // BLoC
    ..registerFactory<RankingsBloc>(() => RankingsBloc(fetchRankingsUsecase: getIt<FetchRankingsUsecase>()));
}
