import 'package:drop_volley/features/matches/data/mapper/match_model_mapper.dart';
import 'package:drop_volley/features/matches/data/models/match_response_model.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';

extension MatchResponseModelMapper on MatchResponseModel {
  MatchByTournamentEntity toEntity() {
    return MatchByTournamentEntity(
      tournamentId: result.first.tournamentKey,
      tournamentName: result.first.tournamentName,
      tournamentType: result.first.eventTypeType,
      matches: result.map((match) => match.toEntity()).toList(),
    );
  }
}
