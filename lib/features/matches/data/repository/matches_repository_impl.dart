import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/core/network/safe_call.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_local_datasource.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_remote_datasource.dart';
import 'package:drop_volley/features/matches/data/mapper/match_response_group_mapper.dart';
import 'package:drop_volley/features/matches/data/models/match_response_model.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/repositories/live_matches_repository.dart';
import 'package:drop_volley/features/matches/domain/repositories/matches_repository.dart';

class MatchesRepositoryImpl implements MatchesRepository {
  const MatchesRepositoryImpl({
    required this._remoteDatasource,
    required this._localDatasource,
    required this._liveMatchesRepository,
  });

  final MatchesRemoteDatasource _remoteDatasource;
  final MatchesLocalDatasource _localDatasource;
  final LiveMatchesRepository _liveMatchesRepository;

  @override
  Future<Result<List<MatchByTournamentEntity>, Failure>> fetchFixturesByDate(DateTime date) {
    return safeCall(() async {
      MatchResponseModel response;
      final now = DateTime.now();

      final cached = await _localDatasource.getFixturesByDate(date);
      if (cached != null) {
        final age = now.difference(cached.cachedAt);

        bool expired = false;

        if (date.dateOnly == now.dateOnly) {
          expired = age > const Duration(minutes: 5);
        } else if (date.isBefore(now.dateOnly)) {
          expired = age > const Duration(days: 1);
        } else {
          expired = age > const Duration(hours: 6);
        }

        if (!expired) {
          response = cached.response;
        } else {
          final remote = await _remoteDatasource.getFixturesByDate(date);
          await _localDatasource.saveFixturesByDate(date: date, response: remote);
          response = remote;
        }
      } else {
        final remote = await _remoteDatasource.getFixturesByDate(date);
        await _localDatasource.saveFixturesByDate(date: date, response: remote);
        response = remote;
      }

      if (response.result.isEmpty) {
        return [];
      }

      // return _groupFixtures(response);
      return response.toTournamentEntities();
    });
  }

  @override
  Stream<List<MatchByTournamentEntity>> watchLiveFixtures() {
    return _liveMatchesRepository.stream;
  }

  @override
  Future<void> connectLiveMatches({String? tournamentKey, String? matchKey, String? playerKey}) {
    return _liveMatchesRepository.connect(tournamentKey: tournamentKey, matchKey: matchKey, playerKey: playerKey);
  }

  @override
  Future<void> disconnectLiveMatches() {
    return _liveMatchesRepository.disconnect();
  }

  @override
  void seedLiveFixtures(List<MatchByTournamentEntity> fixtures) {
    _liveMatchesRepository.seedFixtures(fixtures);
  }

  // List<MatchByTournamentEntity> _groupFixtures(MatchResponseModel response) {
  //   final Map<int, int> visitedTournaments = {};
  //   final List<List<MatchModel>> groupedTournaments = [];

  //   for (final match in response.result) {
  //     if (visitedTournaments.containsKey(match.tournamentKey)) {
  //       final index = visitedTournaments[match.tournamentKey]!;
  //       groupedTournaments[index].add(match);
  //     } else {
  //       final index = groupedTournaments.length;
  //       visitedTournaments[match.tournamentKey] = index;
  //       groupedTournaments.add([match]);
  //     }
  //   }

  //   final data = groupedTournaments.map((tournamentFixtures) {
  //     final model = MatchResponseModel(success: response.success, result: tournamentFixtures).toEntity();
  //     return model;
  //   }).toList();

  //   return data;
  // }
}
