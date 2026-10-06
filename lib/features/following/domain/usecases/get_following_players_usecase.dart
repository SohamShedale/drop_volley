import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';
import 'package:drop_volley/features/rankings/domain/repositories/rankings_repository.dart';

class GetFollowingPlayersUseCase {
  const GetFollowingPlayersUseCase({required this._rankingsRepository});

  final RankingsRepository _rankingsRepository;

  Future<Result<List<RankingsEntity>, Failure>> call() async {
    final atpResult = await _rankingsRepository.fetchRankings(EventType.atp);
    final wtaResult = await _rankingsRepository.fetchRankings(EventType.wta);

    // Both succeeded
    if (atpResult case Success<List<RankingsEntity>, Failure>()) {
      if (wtaResult case Success<List<RankingsEntity>, Failure>()) {
        return Result.success([...atpResult.data, ...wtaResult.data]);
      }
    }

    // ATP succeeded, WTA failed
    if (atpResult case Success<List<RankingsEntity>, Failure>(:final data)) {
      if (wtaResult case FailureResult<List<RankingsEntity>, Failure>()) {
        return Result.success(data);
      }
    }

    // WTA succeeded, ATP failed
    if (wtaResult case Success<List<RankingsEntity>, Failure>(:final data)) {
      if (atpResult case FailureResult<List<RankingsEntity>, Failure>()) {
        return Result.success(data);
      }
    }

    // Both failed
    if (atpResult case FailureResult<List<RankingsEntity>, Failure>(:final failure)) {
      return Result.failure(failure);
    }

    // This should technically be unreachable.
    throw StateError('Unexpected Result state');
  }
}
