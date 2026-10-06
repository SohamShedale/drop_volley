import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/core/network/safe_call.dart';
import 'package:drop_volley/features/following/data/datasource/following_remote_datasource.dart';
import 'package:drop_volley/features/following/data/mapper/tournament_model_mapper.dart';
import 'package:drop_volley/features/following/domain/entities/tournament_entity.dart';
import 'package:drop_volley/features/following/domain/repositories/following_repository.dart';

class FollowingRepositoryImpl implements FollowingRepository {
  const FollowingRepositoryImpl({required this._remoteDatasource});

  final FollowingRemoteDatasource _remoteDatasource;

  @override
  Future<Result<List<TournamentEntity>, Failure>> fetchAllTours() {
    return safeCall(() async {
      final response = await _remoteDatasource.fetchTours();

      return response.result?.map((e) => e.toEntity()).toList() ?? [];
    });
  }
}
