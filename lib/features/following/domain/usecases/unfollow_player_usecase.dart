import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/repositories/following_repository.dart';

class UnfollowPlayerUsecase {
  const UnfollowPlayerUsecase(this._repository);

  final FollowingRepository _repository;

  Future<Result<void, Failure>> call({required String userId, required int playerId}) {
    return _repository.unfollowPlayer(userId: userId, playerId: playerId);
  }
}
