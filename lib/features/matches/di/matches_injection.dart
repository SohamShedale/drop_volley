import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/storage/app_hive_storage.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_local_datasource.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_local_datasource_impl.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_remote_datasource.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_remote_datasource_impl.dart';
import 'package:drop_volley/features/matches/data/repository/matches_repository_impl.dart';
import 'package:drop_volley/features/matches/domain/repositories/matches_repository.dart';
import 'package:drop_volley/features/matches/domain/usecases/fetch_fixtures_usecase.dart';
import 'package:drop_volley/features/matches/presentation/bloc/date_filter/date_selection_bloc.dart';
import 'package:drop_volley/features/matches/presentation/bloc/fixtures/fixtures_bloc.dart';
import 'package:drop_volley/features/matches/presentation/cubit/live_cubit.dart';
import 'package:get_it/get_it.dart';

void registerMatchesDependencies(GetIt getIt) {
  getIt
    // Data
    ..registerLazySingleton<MatchesRemoteDatasource>(
      () => MatchesRemoteDatasourceImpl(apiClient: getIt<ApiClient>(), logger: getIt<AppLogger>()),
    )
    ..registerLazySingleton<MatchesLocalDatasource>(() => MatchesLocalDatasourceImpl(getIt<AppHiveStorage>()))
    // Repositories
    ..registerLazySingleton<MatchesRepository>(
      () => MatchesRepositoryImpl(getIt<MatchesRemoteDatasource>(), getIt<MatchesLocalDatasource>()),
    )
    // Usecase
    ..registerLazySingleton<FetchFixturesUsecase>(() => FetchFixturesUsecase(getIt<MatchesRepository>()))
    // BLoC
    ..registerFactory<DateSelectionBloc>(() => DateSelectionBloc())
    ..registerFactory<FixturesBloc>(
      () => FixturesBloc(getIt<FetchFixturesUsecase>())..add(FetchFixtures(dateTime: DateTime.now())),
    )
    ..registerFactory<LiveCubit>(() => LiveCubit());
}
