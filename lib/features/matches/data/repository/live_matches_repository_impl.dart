import 'dart:async';

import 'package:drop_volley/features/matches/data/datasource/live_matches_datasource.dart';
import 'package:drop_volley/features/matches/data/mapper/match_model_mapper.dart';
import 'package:drop_volley/features/matches/data/models/match_model.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/domain/repositories/live_matches_repository.dart';

class LiveMatchesRepositoryImpl implements LiveMatchesRepository {
  LiveMatchesRepositoryImpl({required this._datasource}) {
    _subscription = _datasource.stream.listen(_onResponse);
  }

  final LiveMatchesDatasource _datasource;
  late final StreamSubscription<MatchModel> _subscription;

  final StreamController<List<MatchByTournamentEntity>> _controller = .broadcast();

  List<MatchByTournamentEntity> _fixtures = [];

  @override
  Stream<List<MatchByTournamentEntity>> get stream => _controller.stream;

  @override
  bool get isConnected => _datasource.isConnected;

  @override
  Future<void> connect({String? tournamentKey, String? matchKey, String? playerKey}) async {
    await _datasource.connect(tournamentKey: tournamentKey, matchKey: matchKey, playerKey: playerKey);
  }

  @override
  Future<void> disconnect() async {
    await _datasource.disconnect();
  }

  @override
  Stream<MatchEntity> watchMatch(int matchId) {
    return stream.expand(
      (tournaments) =>
          tournaments.expand((tournaments) => tournaments.matches).where((match) => match.matchId == matchId),
    );
  }

  @override
  void seedFixtures(List<MatchByTournamentEntity> fixtures) {
    _fixtures = fixtures
        .map(
          (tournament) => MatchByTournamentEntity(
            tournamentId: tournament.tournamentId,
            tournamentName: tournament.tournamentName,
            tournamentType: tournament.tournamentType,
            matches: [...tournament.matches],
          ),
        )
        .toList();
  }

  @override
  Future<void> dispose() async {
    await _subscription.cancel();
    await _datasource.dispose();
    await _controller.close();
  }

  void _onResponse(MatchModel liveMatch) {
    final entity = liveMatch.toEntity();

    if (_merge(entity)) {
      _controller.add(List.unmodifiable(_fixtures));
    }
  }

  bool _merge(MatchEntity liveMatch) {
    for (var tournamentIndex = 0; tournamentIndex < _fixtures.length; tournamentIndex++) {
      final tournament = _fixtures[tournamentIndex];

      final matchIndex = tournament.matches.indexWhere((match) => match.matchId == liveMatch.matchId);

      if (matchIndex == -1) {
        continue;
      }

      final updatedMatches = List<MatchEntity>.from(tournament.matches);

      // TODO: add copywith method to update only required fields.
      updatedMatches[matchIndex] = liveMatch;

      _fixtures[tournamentIndex] = MatchByTournamentEntity(
        tournamentId: tournament.tournamentId,
        tournamentName: tournament.tournamentName,
        tournamentType: tournament.tournamentType,
        matches: updatedMatches,
      );

      return true;
    }
    return false;
  }
}
