import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/core/network/safe_call.dart';
import 'package:drop_volley/features/rankings/data/datasource/rankings_local_datasource.dart';
import 'package:drop_volley/features/rankings/data/datasource/rankings_remote_datasource.dart';
import 'package:drop_volley/features/rankings/data/mapper/rankings_model_mapper.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';
import 'package:drop_volley/features/rankings/domain/repositories/rankings_repository.dart';

class RankingsRepositoryImpl implements RankingsRepository {
  const RankingsRepositoryImpl({required this._remoteDatasource, required this._localDatasource});

  final RankingsRemoteDatasource _remoteDatasource;
  final RankingsLocalDatasource _localDatasource;

  static const _rankingsCacheTtl = Duration(hours: 24);

  @override
  Future<Result<List<RankingsEntity>, Failure>> fetchRankings(EventType type) {
    final eventType = type.name.toUpperCase();

    return safeCall(() async {
      final cached = await _localDatasource.getRankings(eventType);

      if (cached != null && !_isExpired(cached.cachedAt)) {
        return cached.rankings.map((rank) => rank.toEntity()).toList();
      }

      final response = await _remoteDatasource.fetchRankings(eventType);

      final rankings = response.result ?? [];
      await _localDatasource.deleteRankings(eventType);
      await _localDatasource.saveRankings(eventType, rankings);

      return rankings.map((rank) => rank.toEntity()).toList();
    });
  }

  bool _isExpired(DateTime cachedAt) {
    return DateTime.now().difference(cachedAt) >= _rankingsCacheTtl;
  }
}
