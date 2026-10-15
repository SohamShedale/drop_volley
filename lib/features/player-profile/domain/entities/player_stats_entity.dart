import 'package:equatable/equatable.dart';

class PlayerStatsEntity extends Equatable {
  const PlayerStatsEntity({
    required this.season,
    required this.type,
    required this.rank,
    required this.title,
    required this.matchesWon,
    required this.matchesLost,
    required this.hardWon,
    required this.hardLost,
    required this.clayWon,
    required this.clayLost,
    required this.grassWon,
    required this.grassLost,
  });

  final String season;
  final String type;
  final String rank;
  final String title;
  final String matchesWon;
  final String matchesLost;
  final String hardWon;
  final String hardLost;
  final String clayWon;
  final String clayLost;
  final String grassWon;
  final String grassLost;

  @override
  List<Object?> get props => [
    season,
    type,
    rank,
    title,
    matchesWon,
    matchesLost,
    hardWon,
    hardLost,
    clayWon,
    clayLost,
    grassWon,
    grassLost,
  ];
}
