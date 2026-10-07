part of 'following_bloc.dart';

sealed class FollowingState extends Equatable {
  const FollowingState({this.selectedFollowingType = FollowingType.tours});

  final FollowingType selectedFollowingType;

  @override
  List<Object> get props => [selectedFollowingType];
}

final class Loading extends FollowingState {
  const Loading({super.selectedFollowingType});
}

final class FollowingInitial extends FollowingState {
  const FollowingInitial({super.selectedFollowingType});
}

final class FetchedPlayers extends FollowingState {
  const FetchedPlayers({required this.players, super.selectedFollowingType});

  final List<RankingsEntity> players;

  @override
  List<Object> get props => [players, selectedFollowingType];
}

class FetchedTours extends FollowingState {
  const FetchedTours({
    required this.tours,
    required this.tourImagePaths,
    required this.tourImageUrls,
    super.selectedFollowingType,
  });

  final List<TournamentEntity> tours;
  final Map<String, String> tourImagePaths;
  final Map<String, String> tourImageUrls;

  @override
  List<Object> get props => [tours, selectedFollowingType, tourImagePaths, tourImageUrls];
}

final class FetchingError extends FollowingState {
  const FetchingError({required this.failure, super.selectedFollowingType});

  final Failure failure;

  @override
  List<Object> get props => [failure, selectedFollowingType];
}
