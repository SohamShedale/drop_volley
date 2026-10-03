import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';

abstract interface class MatchesRepository {
  Future<Result<List<MatchByTournamentEntity>, Failure>> fetchFixturesByDate(DateTime date);

  Stream<List<MatchByTournamentEntity>> watchLiveFixtures();

  Stream<MatchEntity> watchMatch(int matchId);

  Future<void> connectLiveMatches({String? tournamentKey, String? matchKey, String? playerKey});

  void seedLiveFixtures(List<MatchByTournamentEntity> fixtures);

  Future<void> disconnectLiveMatches();
}
