part of 'player_profile_details_bloc.dart';

sealed class PlayerProfileDetailsEvent extends Equatable {
  const PlayerProfileDetailsEvent();

  @override
  List<Object> get props => [];
}

final class FetchPlayerProfile extends PlayerProfileDetailsEvent {
  const FetchPlayerProfile({required this.playerId});

  final int playerId;

  @override
  List<Object> get props => [playerId];
}
