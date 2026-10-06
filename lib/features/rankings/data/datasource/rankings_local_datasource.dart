import 'package:drop_volley/features/rankings/data/models/rankings_cache_model.dart';
import 'package:drop_volley/features/rankings/data/models/rankings_model.dart';

abstract interface class RankingsLocalDatasource {
  Future<RankingsCacheModel?> getRankings(String type);

  Future<void> saveRankings(String type, List<RankingsModel> rankings);

  Future<void> deleteRankings(String type);
}
