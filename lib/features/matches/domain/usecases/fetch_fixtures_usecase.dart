import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/repositories/matches_repository.dart';

class FetchFixturesUsecase {
  const FetchFixturesUsecase(this._repository);

  final MatchesRepository _repository;

  Future<Result<List<MatchByTournamentEntity>, Failure>> call(DateTime date) {
    return _repository.fetchFixturesByDate(date);
  }
}
