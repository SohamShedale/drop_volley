import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/entities/following_ids_page_entity.dart';
import 'package:drop_volley/features/following/domain/entities/following_preferences_entity.dart';
import 'package:drop_volley/features/following/domain/repositories/following_repository.dart';

class LoadFollowingPreferencesUsecase {
  const LoadFollowingPreferencesUsecase(this._repository);

  final FollowingRepository _repository;

  Future<Result<FollowingPreferencesEntity, Failure>> call({required String userId}) async {
    final tourResult = await _loadAllIds(userId: userId, fetchPage: _repository.getFollowingTourIdsPage);

    switch (tourResult) {
      case FailureResult(:final failure):
        return Result.failure(failure);

      case Success():
        final playerResult = await _loadAllIds(userId: userId, fetchPage: _repository.getFollowingPlayerIdsPage);

        switch (playerResult) {
          case FailureResult(:final failure):
            return Result.failure(failure);

          case Success(:final data):
            return Result.success(FollowingPreferencesEntity(tourIds: tourResult.data, playerIds: data));
        }
    }
  }

  Future<Result<Set<int>, Failure>> _loadAllIds({
    required String userId,
    required Future<Result<FollowingIdsPageEntity, Failure>> Function({
      required String userId,
      String? cursor,
      int limit,
    })
    fetchPage,
  }) async {
    final ids = <int>{};

    String? cursor;

    while (true) {
      final result = await fetchPage(userId: userId, cursor: cursor, limit: 100);

      switch (result) {
        case FailureResult(:final failure):
          return Result.failure(failure);
        case Success(:final data):
          ids.addAll(data.ids);

          if (!data.hasMore) {
            return Result.success(ids);
          }

          final nextCursor = data.nextCursor;

          if (nextCursor == null || nextCursor == cursor) {
            return Result.success(ids);
          }

          cursor = nextCursor;
      }
    }
  }
}
