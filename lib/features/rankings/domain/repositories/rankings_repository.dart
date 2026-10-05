import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';

abstract interface class RankingsRepository {
  Future<Result<List<RankingsEntity>, Failure>> fetchRankings(EventType type);
}
