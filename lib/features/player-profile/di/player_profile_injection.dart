import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/features/player-profile/data/datasource/player_profile_remote_datasource.dart';
import 'package:drop_volley/features/player-profile/data/datasource/player_profile_remote_datasource_impl.dart';
import 'package:drop_volley/features/player-profile/data/repositories/player_profile_repository_impl.dart';
import 'package:drop_volley/features/player-profile/domain/repository/player_profile_repository.dart';
import 'package:drop_volley/features/player-profile/domain/usecases/fetch_player_profile_details_usecase.dart';
import 'package:drop_volley/features/player-profile/presentation/bloc/player_profile_details_bloc.dart';
import 'package:get_it/get_it.dart';

void registerPlayerProfileDependencies(GetIt getIt) {
  getIt
    // Datasource
    ..registerLazySingleton<PlayerProfileRemoteDatasource>(
      () => PlayerProfileRemoteDatasourceImpl(logger: getIt<AppLogger>(), apiClient: getIt<ApiClient>()),
    )
    // Repository
    ..registerLazySingleton<PlayerProfileRepository>(
      () => PlayerProfileRepositoryImpl(remoteDatasource: getIt<PlayerProfileRemoteDatasource>()),
    )
    // Usecase
    ..registerLazySingleton<FetchPlayerProfileDetailsUsecase>(
      () => FetchPlayerProfileDetailsUsecase(getIt<PlayerProfileRepository>()),
    )
    // BLoC
    ..registerFactory<PlayerProfileDetailsBloc>(
      () => PlayerProfileDetailsBloc(fetchDetailsUsecase: getIt<FetchPlayerProfileDetailsUsecase>()),
    );
}
