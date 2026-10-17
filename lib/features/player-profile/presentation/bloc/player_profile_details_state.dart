part of 'player_profile_details_bloc.dart';

sealed class PlayerProfileDetailsState extends Equatable {
  const PlayerProfileDetailsState();

  @override
  List<Object> get props => [];
}

final class PlayerProfileDetailsInitial extends PlayerProfileDetailsState {}

final class LoadingPlayerDetails extends PlayerProfileDetailsState {
  const LoadingPlayerDetails();
}

final class FetchedPlayerDetails extends PlayerProfileDetailsState {
  const FetchedPlayerDetails({required this.playerDetails});

  final PlayerProfileEntity playerDetails;

  @override
  List<Object> get props => [playerDetails];
}

final class FetchedDetailsFailure extends PlayerProfileDetailsState {
  const FetchedDetailsFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}
