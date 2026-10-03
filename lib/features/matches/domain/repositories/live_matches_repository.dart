import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';

abstract interface class LiveMatchesRepository {
  Stream<List<MatchByTournamentEntity>> get stream;

  bool get isConnected;

  Future<void> connect({String? tournamentKey, String? matchKey, String? playerKey});

  Future<void> disconnect();

  Stream<MatchEntity> watchMatch(int matchId);

  void seedFixtures(List<MatchByTournamentEntity> fixtures);

  Future<void> dispose();
}
