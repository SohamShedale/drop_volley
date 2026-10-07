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

class LoadTourImage extends FollowingEvent {
  const LoadTourImage({required this.tourId});

  final String tourId;

  @override
  List<Object> get props => [tourId];
}
