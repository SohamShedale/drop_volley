import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/entities/tournament_entity.dart';
import 'package:drop_volley/features/following/domain/repositories/following_repository.dart';

class FetchAllToursUsecase {
  const FetchAllToursUsecase(this._repository);

  final FollowingRepository _repository;

  Future<Result<List<TournamentEntity>, Failure>> call() {
    return _repository.fetchAllTours();
  }
}
