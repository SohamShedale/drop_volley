import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/entities/following_tours_and_players_entity.dart';
import 'package:drop_volley/features/following/domain/repositories/following_repository.dart';

class GetFollowingToursAndPlayersUsecase {
  const GetFollowingToursAndPlayersUsecase(this._repository);

  final FollowingRepository _repository;

  Future<Result<FollowingToursAndPlayersEntity, Failure>> call() {
    return _repository.getFollowingToursAndPlayers();
  }
}
