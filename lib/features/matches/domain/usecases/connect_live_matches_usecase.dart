import 'package:drop_volley/features/matches/domain/repositories/matches_repository.dart';

class ConnectLiveMatchesUsecase {
  const ConnectLiveMatchesUsecase(this._repository);

  final MatchesRepository _repository;

  Future<void> call({String? tournamentKey, String? matchKey, String? playerKey}) {
    return _repository.connectLiveMatches(tournamentKey: tournamentKey, matchKey: matchKey, playerKey: playerKey);
  }
}
