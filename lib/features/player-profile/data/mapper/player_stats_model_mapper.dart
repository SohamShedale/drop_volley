import 'package:drop_volley/features/player-profile/data/models/player_stats_model.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_stats_entity.dart';

extension PlayerStatsModelMapper on PlayerStatsModel {
  PlayerStatsEntity toEntity() {
    return PlayerStatsEntity(
      season: season,
      type: type,
      rank: rank,
      titles: titles,
      matchesWon: matchesWon,
      matchesLost: matchesLost,
      hardWon: hardWon,
      hardLost: hardLost,
      clayWon: clayWon,
      clayLost: clayLost,
      grassWon: grassWon,
      grassLost: grassLost,
    );
  }
}
