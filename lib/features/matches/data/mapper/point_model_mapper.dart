import 'package:drop_volley/features/matches/data/models/point_model.dart';
import 'package:drop_volley/features/matches/domain/entities/points_entity.dart';

extension PointModelMapper on PointModel {
  PointsEntity toEntity() {
    return PointsEntity(
      pointNumber: numberPoint,
      score: score,
      breakPoint: breakPoint,
      setPoint: setPoint,
      matchPoint: matchPoint,
    );
  }
}
