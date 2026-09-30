import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/repositories/matches_repository.dart';

class SeedLiveFixturesUsecase {
  const SeedLiveFixturesUsecase(this._repository);

  final MatchesRepository _repository;

  void call(List<MatchByTournamentEntity> fixtures) {
    _repository.seedLiveFixtures(fixtures);
  }
}
