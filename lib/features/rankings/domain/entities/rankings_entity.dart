import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:equatable/equatable.dart';

class RankingsEntity extends Equatable {
  const RankingsEntity({
    required this.playerrank,
    required this.playerId,
    required this.playerName,
    required this.league,
    required this.movement,
    required this.country,
    required this.points,
  });

  final int playerrank;
  final int playerId;
  final String playerName;
  final String league;
  final RankMovement movement;
  final String country;
  final String points;

  @override
  List<Object> get props => [playerrank, playerId, playerName, league, movement, country, points];
}
