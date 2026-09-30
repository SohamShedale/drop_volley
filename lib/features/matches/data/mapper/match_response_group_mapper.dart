import 'package:drop_volley/features/matches/data/mapper/match_response_model_mapper.dart';
import 'package:drop_volley/features/matches/data/models/match_model.dart';
import 'package:drop_volley/features/matches/data/models/match_response_model.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';

extension MatchResponseGroupMapper on MatchResponseModel {
  List<MatchByTournamentEntity> toTournamentEntities() {
    if (result.isEmpty) {
      return [];
    }

    final Map<int, List<MatchModel>> grouped = {};

    for (final MatchModel match in result) {
      grouped.putIfAbsent(match.tournamentKey, () => <MatchModel>[]);
      grouped[match.tournamentKey]!.add(match);
    }

    return grouped.values
        .map((List<MatchModel> matches) => MatchResponseModel(success: success, result: matches).toEntity())
        .toList();
  }
}
