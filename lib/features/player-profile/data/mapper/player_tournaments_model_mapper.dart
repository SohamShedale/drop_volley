import 'package:drop_volley/features/player-profile/data/models/player_tournaments_model.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_tournaments_entity.dart';

extension PlayerTournamentsModelMapper on PlayerTournamentsModel {
  PlayerTournamentsEntity toEntity() {
    return PlayerTournamentsEntity(name: name, season: season, type: type, surface: surface, prize: prize);
  }
}
