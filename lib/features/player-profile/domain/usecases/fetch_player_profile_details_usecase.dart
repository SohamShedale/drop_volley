import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_profile_entity.dart';
import 'package:drop_volley/features/player-profile/domain/repository/player_profile_repository.dart';

class FetchPlayerProfileDetailsUsecase {
  const FetchPlayerProfileDetailsUsecase(this._repository);

  final PlayerProfileRepository _repository;

  Future<Result<PlayerProfileEntity, Failure>> call(int playerId) {
    return _repository.fetchPlayerProfileDetails(playerId);
  }
}
