import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/core/network/safe_call.dart';
import 'package:drop_volley/features/following/data/datasource/following_local_datasource.dart';
import 'package:drop_volley/features/following/data/datasource/following_remote_datasource.dart';
import 'package:drop_volley/features/following/data/mapper/tournament_model_mapper.dart';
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
}
