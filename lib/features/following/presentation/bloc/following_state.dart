part of 'following_bloc.dart';

sealed class FollowingState extends Equatable {
  const FollowingState({this.selectedFollowingType = FollowingType.tours});

  final FollowingType selectedFollowingType;

  @override
  List<Object> get props => [selectedFollowingType];
}

final class FollowingInitial extends FollowingState {
  const FollowingInitial({super.selectedFollowingType});
}

final class FetchedPlayers extends FollowingState {
  const FetchedPlayers({required this.players, super.selectedFollowingType});

  final List<RankingsEntity> players;

  @override
  List<Object> get props => [players];
}

final class FetchingError extends FollowingState {
  const FetchingError({required this.failure, super.selectedFollowingType});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}
