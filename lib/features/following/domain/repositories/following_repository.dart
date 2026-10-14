import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/entities/following_ids_page_entity.dart';
import 'package:drop_volley/features/following/domain/entities/tournament_entity.dart';

abstract interface class FollowingRepository {
  Future<Result<List<TournamentEntity>, Failure>> fetchAllTours();

  Future<Result<Map<String, String>, Failure>> getTourImagePaths();

  Future<Result<String, Failure>> getTourImageUrl(String imagePath);

  Future<Result<FollowingIdsPageEntity, Failure>> getFollowingTourIdsPage({
    required String userId,
    String? cursor,
    int limit = 20,
  });

  Future<Result<FollowingIdsPageEntity, Failure>> getFollowingPlayerIdsPage({
    required String userId,
    String? cursor,
    int limit = 20,
  });

  Future<Result<void, Failure>> followTour({required String userId, required int tourId});

  Future<Result<void, Failure>> unfollowTour({required String userId, required int tourId});

  Future<Result<void, Failure>> followPlayer({required String userId, required int playerId});

  Future<Result<void, Failure>> unfollowPlayer({required String userId, required int playerId});
}
