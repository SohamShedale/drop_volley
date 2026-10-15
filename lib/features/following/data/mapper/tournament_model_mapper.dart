import 'package:drop_volley/features/following/data/model/tournament_model.dart';
import 'package:drop_volley/features/following/domain/entities/tournament_entity.dart';

extension TournamentModelMapper on TournamentModel {
  TournamentEntity toEntity() {
    return TournamentEntity(
      tournamentKey: tournamentKey,
      tournamentName: tournamentName,
      eventKey: eventTypeKey,
      eventType: eventTypeType,
      tournamentSurface: tournamentSourface ?? '',
    );
  }
}
