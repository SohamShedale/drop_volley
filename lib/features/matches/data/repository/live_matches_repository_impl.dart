import 'dart:async';

import 'package:drop_volley/features/matches/data/datasource/live_matches_datasource.dart';
import 'package:drop_volley/features/matches/data/mapper/match_response_group_mapper.dart';
import 'package:drop_volley/features/matches/data/models/match_response_model.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/repositories/live_matches_repository.dart';

class LiveMatchesRepositoryImpl implements LiveMatchesRepository {
  LiveMatchesRepositoryImpl({required this._datasource}) {
    _subscription = _datasource.stream.listen(_onResponse);
  }

  final LiveMatchesDatasource _datasource;
  late final StreamSubscription<MatchResponseModel> _subscription;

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
  Future<void> dispose() async {
    await _subscription.cancel();
    await _datasource.dispose();
    await _controller.close();
  }

  void _onResponse(MatchResponseModel response) {
    final List<MatchByTournamentEntity> grouped = response.toTournamentEntities();

    if (_fixtures.isEmpty) {
      _fixtures = grouped;
    } else {
      _merge(grouped);
    }

    _controller.add(List.unmodifiable(_fixtures));
  }

  void _merge(List<MatchByTournamentEntity> live) {
    for (final liveTournament in live) {
      final tournamentIndex = _fixtures.indexWhere((t) => t.tournamentId == liveTournament.tournamentId);

      if (tournamentIndex == -1) {
        _fixtures.add(liveTournament);
        continue;
      }

      final existingTournament = _fixtures[tournamentIndex];

      final updatedMatches = [...existingTournament.matches];

      for (final liveMatch in liveTournament.matches) {
        final matchIndex = updatedMatches.indexWhere((m) => m.matchId == liveMatch.matchId);

        if (matchIndex == -1) {
          updatedMatches.add(liveMatch);
        } else {
          updatedMatches[matchIndex] = liveMatch;
        }
      }

      _fixtures[tournamentIndex] = MatchByTournamentEntity(
        tournamentId: existingTournament.tournamentId,
        tournamentName: existingTournament.tournamentName,
        tournamentType: existingTournament.tournamentType,
        matches: updatedMatches,
      );
    }
  }
}
