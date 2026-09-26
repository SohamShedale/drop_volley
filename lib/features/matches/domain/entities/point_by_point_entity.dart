import 'package:drop_volley/features/matches/domain/entities/points_entity.dart';
import 'package:equatable/equatable.dart';

class PointByPointEntity extends Equatable {
  const PointByPointEntity({
    this.setNumber,
    this.gameNumber,
    this.playerServed,
    this.serveWinner,
    this.serveLost,
    this.score,
    required this.points,
  });

  final String? setNumber;
  final String? gameNumber;
  final String? playerServed;
  final String? serveWinner;
  final String? serveLost;
  final String? score;
  final List<PointsEntity> points;

  @override
  List<Object?> get props => [setNumber, gameNumber, playerServed, serveWinner, serveLost, score, points];
}
