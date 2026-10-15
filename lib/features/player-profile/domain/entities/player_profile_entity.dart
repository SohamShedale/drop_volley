import 'package:drop_volley/features/player-profile/domain/entities/player_stats_entity.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_tournaments_entity.dart';
import 'package:equatable/equatable.dart';

class PlayerProfileEntity extends Equatable {
  const PlayerProfileEntity({
    required this.id,
    required this.fullName,
    required this.country,
    required this.birthDate,
    required this.profileImage,
    this.stats = const [],
    this.tournaments = const [],
  });

  final int id;
  final String fullName;
  final String country;
  final String birthDate;
  final String profileImage;
  final List<PlayerStatsEntity> stats;
  final List<PlayerTournamentsEntity> tournaments;

  @override
  List<Object?> get props => [id, fullName, country, birthDate, profileImage, stats, tournaments];
}
