import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/guide/domain/entities/guide_entity.dart';
import 'package:drop_volley/features/guide/domain/repositories/guide_repository.dart';

class FetchTennisGuideUsecase {
  const FetchTennisGuideUsecase(this._repository);

  final GuideRepository _repository;

  Future<Result<GuideEntity, Failure>> call() {
    return _repository.fetchTennisGuide();
  }
}
