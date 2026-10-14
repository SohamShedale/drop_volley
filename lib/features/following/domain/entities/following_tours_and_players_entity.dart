import 'package:equatable/equatable.dart';

class FollowingToursAndPlayersEntity extends Equatable {
  const FollowingToursAndPlayersEntity({required this.tours, required this.players});

  final List<int> tours;
  final List<int> players;

  @override
  List<Object?> get props => [tours, players];
}
