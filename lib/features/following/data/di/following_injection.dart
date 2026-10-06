import 'package:drop_volley/features/following/domain/usecases/get_following_players_usecase.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:drop_volley/features/rankings/domain/repositories/rankings_repository.dart';
import 'package:get_it/get_it.dart';

void registerFollowingDependencies(GetIt getIt) {
  getIt
    // Usecases
    ..registerLazySingleton<GetFollowingPlayersUseCase>(
      () => GetFollowingPlayersUseCase(rankingsRepository: getIt<RankingsRepository>()),
    )
    // BLoC
    ..registerFactory<FollowingBloc>(
      () => FollowingBloc(getFollowingPlayersUseCase: getIt<GetFollowingPlayersUseCase>()),
    );
}
