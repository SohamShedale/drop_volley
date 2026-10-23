import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/guide/domain/entities/guide_entity.dart';

abstract interface class GuideRepository {
  Future<Result<GuideEntity, Failure>> fetchTennisGuide();
}
