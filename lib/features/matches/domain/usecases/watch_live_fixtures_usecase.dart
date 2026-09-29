import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/repositories/matches_repository.dart';

class WatchLiveFixturesUsecase {
  const WatchLiveFixturesUsecase(this._repository);

  final MatchesRepository _repository;

  Stream<List<MatchByTournamentEntity>> call() {
    return _repository.watchLiveFixtures();
  }
}
