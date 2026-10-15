import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/entities/following_ids_page_entity.dart';
import 'package:drop_volley/features/following/domain/repositories/following_repository.dart';

class GetFollowingPlayerIdsPageUseCase {
  const GetFollowingPlayerIdsPageUseCase(this._repository);

  final FollowingRepository _repository;

  Future<Result<FollowingIdsPageEntity, Failure>> call({required String userId, String? cursor, int limit = 20}) {
    return _repository.getFollowingPlayerIdsPage(userId: userId, cursor: cursor, limit: limit);
  }
}
