import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/features/rankings/data/models/rankings_model.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';

extension RankingsModelMapper on RankingsModel {
  RankingsEntity toEntity() {
    return RankingsEntity(
      playerRank: place,
      playerId: playerKey,
      playerName: player,
      league: league,
      movement: getRankMovement,
      country: country,
      points: points,
    );
  }

  RankMovement get getRankMovement {
    if (movement.toLowerCase().contains('up')) {
      return RankMovement.up;
    } else if (movement.toLowerCase().contains('down')) {
      return RankMovement.down;
    }
    return RankMovement.same;
  }
}
