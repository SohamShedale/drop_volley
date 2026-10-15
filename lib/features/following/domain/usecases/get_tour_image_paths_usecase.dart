import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/repositories/following_repository.dart';

class GetTourImagePathsUseCase {
  GetTourImagePathsUseCase({required this._repository});

  final FollowingRepository _repository;

  Future<Result<Map<String, String>, Failure>> call() {
    return _repository.getTourImagePaths();
  }
}
