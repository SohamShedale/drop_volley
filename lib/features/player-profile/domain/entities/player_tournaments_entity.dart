import 'package:equatable/equatable.dart';

class PlayerTournamentsEntity extends Equatable {
  const PlayerTournamentsEntity({
    required this.name,
    required this.season,
    required this.type,
    required this.surface,
    required this.prize,
  });

  final String name;
  final String season;
  final String type;
  final String surface;
  final String prize;

  @override
  List<Object?> get props => [name, season, type, surface, prize];
}
