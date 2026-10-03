import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/domain/repositories/matches_repository.dart';

class WatchMatchUsecase {
  const WatchMatchUsecase(this._repository);

  final MatchesRepository _repository;

  Stream<MatchEntity> call(int matchId) {
    return _repository.watchMatch(matchId);
  }
}
