import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/core/network/safe_call.dart';
import 'package:drop_volley/features/following/data/datasource/following_local_datasource.dart';
import 'package:drop_volley/features/following/data/datasource/following_remote_datasource.dart';
import 'package:drop_volley/features/following/data/mapper/following_ids_page_model_mapper.dart';
import 'package:drop_volley/features/following/data/mapper/tournament_model_mapper.dart';
import 'package:drop_volley/features/following/domain/entities/following_ids_page_entity.dart';
import 'package:drop_volley/features/following/domain/entities/tournament_entity.dart';
import 'package:drop_volley/features/following/domain/repositories/following_repository.dart';

class FollowingRepositoryImpl implements FollowingRepository {
  const FollowingRepositoryImpl({required this._remoteDatasource, required this._localDatasource});

  final FollowingRemoteDatasource _remoteDatasource;
  final FollowingLocalDatasource _localDatasource;

  @override
  Future<Result<List<TournamentEntity>, Failure>> fetchAllTours() {
    return safeCall(() async {
      final result = await _localDatasource.getAllTours();

      if (result != null) {
        return result.map((tour) => tour.toEntity()).toList();
      }

      final response = await _remoteDatasource.fetchTours();

      final tours = response.result ?? [];

      await _localDatasource.saveAllTours(tours);

      return tours.map((e) => e.toEntity()).toList();
    });
  }

  @override
  Future<Result<Map<String, String>, Failure>> getTourImagePaths() {
    return safeCall(() => _remoteDatasource.getTourImagePaths());
  }

  @override
  Future<Result<String, Failure>> getTourImageUrl(String imagePath) {
    return safeCall(() => _remoteDatasource.getTourImageUrl(imagePath));
  }

  @override
  Future<Result<FollowingIdsPageEntity, Failure>> getFollowingTourIdsPage({
    required String userId,
    String? cursor,
    int limit = 20,
  }) {
    return safeCall(() async {
      final model = await _remoteDatasource.getFollowingTourIdsPage(userId: userId, cursor: cursor, limit: limit);
      return model.toEntity();
    });
  }

  @override
  Future<Result<FollowingIdsPageEntity, Failure>> getFollowingPlayerIdsPage({
    required String userId,
    String? cursor,
    int limit = 20,
  }) {
    return safeCall(() async {
      final model = await _remoteDatasource.getFollowingPlayerIdsPage(userId: userId, cursor: cursor, limit: limit);
      return model.toEntity();
    });
  }

  @override
  Future<Result<void, Failure>> followTour({required String userId, required int tourId}) {
    return safeCall(() async {
      return await _remoteDatasource.followTour(userId: userId, tourId: tourId);
    });
  }

  @override
  Future<Result<void, Failure>> unfollowTour({required String userId, required int tourId}) {
    return safeCall(() async {
      return await _remoteDatasource.unfollowTour(userId: userId, tourId: tourId);
    });
  }

  @override
  Future<Result<void, Failure>> followPlayer({required String userId, required int playerId}) {
    return safeCall(() async {
      return await _remoteDatasource.followPlayer(userId: userId, playerId: playerId);
    });
  }

  @override
  Future<Result<void, Failure>> unfollowPlayer({required String userId, required int playerId}) {
    return safeCall(() async {
      return await _remoteDatasource.unfollowPlayer(userId: userId, playerId: playerId);
    });
  }
}
