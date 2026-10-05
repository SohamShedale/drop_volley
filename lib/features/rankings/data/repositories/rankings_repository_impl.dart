import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/core/network/safe_call.dart';
import 'package:drop_volley/features/rankings/data/datasource/rankings_remote_datasource.dart';
import 'package:drop_volley/features/rankings/data/mapper/rankings_model_mapper.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';
import 'package:drop_volley/features/rankings/domain/repositories/rankings_repository.dart';

class RankingsRepositoryImpl implements RankingsRepository {
  const RankingsRepositoryImpl({required this._remoteDatasource});

  final RankingsRemoteDatasource _remoteDatasource;

  @override
  Future<Result<List<RankingsEntity>, Failure>> fetchRankings(EventType type) {
    final eventType = type.name.toUpperCase();

    return safeCall(() async {
      final rankings = await _remoteDatasource.fetchRankings(eventType);

      return rankings.result?.map((rank) => rank.toEntity()).toList() ?? [];
    });
  }
}
