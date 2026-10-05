import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';
import 'package:drop_volley/features/rankings/domain/repositories/rankings_repository.dart';

class FetchRankingsUsecase {
  const FetchRankingsUsecase(this._repository);

  final RankingsRepository _repository;

  Future<Result<List<RankingsEntity>, Failure>> call(EventType type) {
    return _repository.fetchRankings(type);
  }
}
