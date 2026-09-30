import 'package:drop_volley/features/matches/domain/repositories/matches_repository.dart';

class DisconnectLiveMatchesUsecase {
  const DisconnectLiveMatchesUsecase(this._repository);

  final MatchesRepository _repository;

  Future<void> call() {
    return _repository.disconnectLiveMatches();
  }
}
