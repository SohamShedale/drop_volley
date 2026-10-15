import 'package:drop_volley/features/player-profile/data/mapper/player_stats_model_mapper.dart';
import 'package:drop_volley/features/player-profile/data/mapper/player_tournaments_model_mapper.dart';
import 'package:drop_volley/features/player-profile/data/models/player_profile_model.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_profile_entity.dart';

extension PlayerProfileModelMapper on PlayerProfileModel {
  PlayerProfileEntity toEntity() {
    return PlayerProfileEntity(
      id: playerKey,
      fullName: playerFullName,
      country: playerCountry,
      birthDate: playerBday,
      profileImage: playerLogo,
      stats: stats.map((stat) => stat.toEntity()).toList(),
      tournaments: tournaments.map((tournament) => tournament.toEntity()).toList(),
    );
  }
}
