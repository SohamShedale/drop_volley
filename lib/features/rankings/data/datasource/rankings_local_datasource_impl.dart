import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/storage/app_hive_storage.dart';
import 'package:drop_volley/core/storage/hive_boxes.dart';
import 'package:drop_volley/features/rankings/data/datasource/rankings_local_datasource.dart';
import 'package:drop_volley/features/rankings/data/models/rankings_cache_model.dart';
import 'package:drop_volley/features/rankings/data/models/rankings_model.dart';

class RankingsLocalDatasourceImpl implements RankingsLocalDatasource {
  const RankingsLocalDatasourceImpl({required this._storage, required this._logger});

  final AppHiveStorage _storage;
  final AppLogger _logger;

  @override
  Future<RankingsCacheModel?> getRankings(String type) async {
    try {
      final raw = await _storage.read<dynamic>(boxName: HiveBoxes.rankings, key: type.toLowerCase());

      if (raw == null || raw is! Map) {
        return null;
      }

      final json = Map<String, dynamic>.from(raw);

      final cachedAt = DateTime.parse(json['cachedAt'] as String);

      final rankings = (json['rankings'] as List<dynamic>? ?? [])
          .map((item) => RankingsModel.fromJson(Map<String, dynamic>.from(item as Map)))
          .toList();

      return RankingsCacheModel(rankings: rankings, cachedAt: cachedAt);
    } catch (e, stackTrace) {
      _logger.error('Error reading cached $type rankings', error: e, stackTrace: stackTrace);

      return null;
    }
  }

  @override
  Future<void> saveRankings(String type, List<RankingsModel> rankings) async {
    try {
      final key = type.toLowerCase();

      final data = {'cachedAt': DateTime.now().toIso8601String(), 'rankings': rankings.map((e) => e.toJson()).toList()};

      await _storage.write(boxName: HiveBoxes.rankings, key: key, value: data);

      _logger.info('$type rankings saved to local storage');
    } catch (e, stackTrace) {
      _logger.error('Error saving cached $type rankings', error: e, stackTrace: stackTrace);

      rethrow;
    }
  }

  @override
  Future<void> deleteRankings(String type) async {
    try {
      await _storage.delete(boxName: HiveBoxes.rankings, key: type.toLowerCase());
    } catch (e, stackTrace) {
      _logger.error('Error deleting cached $type rankings', error: e, stackTrace: stackTrace);
    }
  }
}
