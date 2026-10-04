import 'package:drop_volley/features/matches/domain/entities/player_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/point_by_point_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/statistics_entity.dart';
import 'package:equatable/equatable.dart';

class MatchEntity extends Equatable {
  const MatchEntity({
    required this.tournamentId,
    required this.matchId,
    this.isLive = false,
    required this.eventStatus,
    this.isScheduled = false,
    this.scheduledTime,
    this.scheduledDate,
    this.tournamentRound,
    required this.playerA,
    required this.playerB,
    this.pointByPoint = const [],
    this.statistics = const [],
  });

  final int tournamentId;
  final int matchId;
  final bool isLive;
  final String eventStatus;
  final bool isScheduled;
  final String? scheduledTime;
  final String? scheduledDate;
  final String? tournamentRound;
  final PlayerEntity playerA;
  final PlayerEntity playerB;
  final List<PointByPointEntity> pointByPoint;
  final List<StatisticsEntity> statistics;

  @override
  List<Object?> get props => [
    matchId,
    isLive,
    eventStatus,
    isScheduled,
    scheduledTime,
    scheduledDate,
    tournamentRound,
    playerA,
    playerB,
    pointByPoint,
    statistics,
  ];
}
