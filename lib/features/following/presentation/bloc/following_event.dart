part of 'following_bloc.dart';

sealed class FollowingEvent extends Equatable {
  const FollowingEvent();

  @override
  List<Object> get props => [];
}

final class ChangeFollowingType extends FollowingEvent {
  const ChangeFollowingType(this.type);

  final FollowingType type;

  @override
  List<Object> get props => [type];
}

final class GetAllPlayers extends FollowingEvent {
  const GetAllPlayers();
}

final class GetAllTours extends FollowingEvent {
  const GetAllTours();
}

final class SearchPlayer extends FollowingEvent {
  const SearchPlayer({required this.query});

  final String query;

  @override
  List<Object> get props => [query];
}

final class SearchTour extends FollowingEvent {
  const SearchTour({required this.query});

  final String query;

  @override
  List<Object> get props => [query];
}

final class LoadTourImage extends FollowingEvent {
  const LoadTourImage({required this.tourId});

  final String tourId;

  @override
  List<Object> get props => [tourId];
}

final class LoadFollowingPreferences extends FollowingEvent {
  const LoadFollowingPreferences({required this.userId});

  final String userId;

  @override
  List<Object> get props => [userId];
}

final class ClearFollowingPreferences extends FollowingEvent {
  const ClearFollowingPreferences();

  @override
  List<Object> get props => [];
}

final class FollowTourRequested extends FollowingEvent {
  const FollowTourRequested({required this.tourId});

  final int tourId;

  @override
  List<Object> get props => [tourId];
}

final class UnfollowTourRequested extends FollowingEvent {
  const UnfollowTourRequested({required this.tourId});

  final int tourId;

  @override
  List<Object> get props => [tourId];
}

final class FollowPlayerRequested extends FollowingEvent {
  const FollowPlayerRequested({required this.playerId});

  final int playerId;

  @override
  List<Object> get props => [playerId];
}

final class UnfollowPlayerRequested extends FollowingEvent {
  const UnfollowPlayerRequested({required this.playerId});

  final int playerId;

  @override
  List<Object> get props => [playerId];
}
