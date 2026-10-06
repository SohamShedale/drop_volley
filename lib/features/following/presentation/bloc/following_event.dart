part of 'following_bloc.dart';

sealed class FollowingEvent extends Equatable {
  const FollowingEvent();

  @override
  List<Object> get props => [];
}

final class GetAllPlayers extends FollowingEvent {
  const GetAllPlayers();
}

final class GetAllTours extends FollowingEvent {
  const GetAllTours();
}
