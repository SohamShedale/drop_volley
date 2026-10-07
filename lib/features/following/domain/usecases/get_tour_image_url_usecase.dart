import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/repositories/following_repository.dart';

class GetTourImageUrlUseCase {
  GetTourImageUrlUseCase({required this._repository});

  final FollowingRepository _repository;

  Future<Result<String, Failure>> call(String imagePath) {
    return _repository.getTourImageUrl(imagePath);
  }
}
