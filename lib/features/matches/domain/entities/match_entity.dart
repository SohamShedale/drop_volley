import 'package:drop_volley/features/matches/domain/entities/player_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/point_by_point_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/statistics_entity.dart';
import 'package:equatable/equatable.dart';

class MatchEntity extends Equatable {
  const MatchEntity({
    required this.matchId,
    required this.matchStatus,
    this.stageLocation,
    required this.playerA,
    required this.playerB,
    this.pointByPoint = const [],
    this.statistics = const [],
  });

  final String matchId;
  final String matchStatus;
  final String? stageLocation;
  final PlayerEntity playerA;
  final PlayerEntity playerB;
  final List<PointByPointEntity> pointByPoint;
  final List<StatisticsEntity> statistics;

  @override
  List<Object?> get props => [matchId, matchStatus, stageLocation, playerA, playerB, pointByPoint, statistics];
}
