import 'package:drop_volley/features/matches/data/mapper/point_model_mapper.dart';
import 'package:drop_volley/features/matches/data/models/point_by_point_model.dart';
import 'package:drop_volley/features/matches/domain/entities/point_by_point_entity.dart';

extension PointByPointModelMapper on PointByPointModel {
  PointByPointEntity toEntity() {
    return PointByPointEntity(
      setNumber: setNumber,
      gameNumber: numberGame,
      playerServed: playerServed,
      serveWinner: serveWinner,
      score: score,
      points: points?.map((point) => point.toEntity()).toList() ?? [],
    );
  }
}
