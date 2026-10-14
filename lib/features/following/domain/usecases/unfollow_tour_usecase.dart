import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/repositories/following_repository.dart';

class UnfollowTourUsecase {
  const UnfollowTourUsecase(this._repository);

  final FollowingRepository _repository;

  Future<Result<void, Failure>> call({required String userId, required int tourId}) {
    return _repository.unfollowTour(userId: userId, tourId: tourId);
  }
}
