part of 'following_bloc.dart';

sealed class FollowingState extends Equatable {
  const FollowingState({
    this.selectedFollowingType = FollowingType.tours,
    this.followedPlayerIds = const {},
    this.followedTourIds = const {},
    this.preferencesLoaded = false,
  });

  final FollowingType selectedFollowingType;
  final Set<int> followedPlayerIds;
  final Set<int> followedTourIds;
  final bool preferencesLoaded;

  @override
  List<Object> get props => [selectedFollowingType, followedPlayerIds, followedTourIds, preferencesLoaded];
}

final class Loading extends FollowingState {
  const Loading({super.selectedFollowingType, super.followedPlayerIds, super.followedTourIds, super.preferencesLoaded});
}

final class FollowingInitial extends FollowingState {
  const FollowingInitial({
    super.selectedFollowingType,
    super.followedPlayerIds,
    super.followedTourIds,
    super.preferencesLoaded,
  });
}

final class FetchedPlayers extends FollowingState {
  const FetchedPlayers({
    required this.players,
    required super.followedPlayerIds,
    required super.followedTourIds,
    required super.preferencesLoaded,
    super.selectedFollowingType,
  });

  final List<RankingsEntity> players;

  @override
  List<Object> get props => [...super.props, players];
}

class FetchedTours extends FollowingState {
  const FetchedTours({
    required this.tours,
    required this.tourImagePaths,
    required this.tourImageUrls,
    required super.followedPlayerIds,
    required super.followedTourIds,
    required super.preferencesLoaded,
    super.selectedFollowingType,
  });

  final List<TournamentEntity> tours;
  final Map<String, String> tourImagePaths;
  final Map<String, String> tourImageUrls;

  @override
  List<Object> get props => [...super.props, tours, tourImagePaths, tourImageUrls];
}

final class FetchingError extends FollowingState {
  const FetchingError({
    required this.failure,
    super.followedPlayerIds,
    super.followedTourIds,
    super.preferencesLoaded,
    super.selectedFollowingType,
  });

  final Failure failure;

  @override
  List<Object> get props => [...super.props, failure];
}
