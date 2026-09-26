import 'package:drop_volley/features/matches/data/models/point_by_point_model.dart';
import 'package:drop_volley/features/matches/data/models/score_model.dart';
import 'package:drop_volley/features/matches/data/models/statistic_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'match_model.g.dart';

@JsonSerializable(explicitToJson: true)
class MatchModel {
  const MatchModel({
    required this.eventKey,
    required this.eventDate,
    required this.eventTime,
    required this.eventFirstPlayer,
    required this.firstPlayerKey,
    required this.eventSecondPlayer,
    required this.secondPlayerKey,
    required this.eventFinalResult,
    required this.eventGameResult,
    required this.eventServe,
    required this.eventWinner,
    required this.eventStatus,
    required this.eventTypeType,
    required this.tournamentName,
    required this.tournamentKey,
    required this.tournamentRound,
    required this.tournamentSeason,
    required this.eventLive,
    this.eventQualification,
    required this.eventFirstPlayerLogo,
    required this.eventSecondPlayerLogo,
    required this.pointByPoint,
    required this.scores,
    required this.statistics,
  });

  @JsonKey(name: 'event_key')
  final int eventKey;

  @JsonKey(name: 'event_date')
  final DateTime eventDate;

  @JsonKey(name: 'event_time')
  final String eventTime;

  @JsonKey(name: 'event_first_player')
  final String eventFirstPlayer;

  @JsonKey(name: 'first_player_key')
  final int firstPlayerKey;

  @JsonKey(name: 'event_second_player')
  final String eventSecondPlayer;

  @JsonKey(name: 'second_player_key')
  final int secondPlayerKey;

  @JsonKey(name: 'event_final_result')
  final String eventFinalResult;

  @JsonKey(name: 'event_game_result')
  final String eventGameResult;

  @JsonKey(name: 'event_serve')
  final String? eventServe;

  @JsonKey(name: 'event_winner')
  final String? eventWinner;

  @JsonKey(name: 'event_status')
  final String eventStatus;

  @JsonKey(name: 'event_type_type')
  final String eventTypeType;

  @JsonKey(name: 'tournament_name')
  final String tournamentName;

  @JsonKey(name: 'tournament_key')
  final int tournamentKey;

  @JsonKey(name: 'tournament_round')
  final String? tournamentRound;

  @JsonKey(name: 'tournament_season')
  final String tournamentSeason;

  @JsonKey(name: 'event_live')
  final String eventLive;

  @JsonKey(name: 'event_qualification')
  final String? eventQualification;

  @JsonKey(name: 'event_first_player_logo')
  final String? eventFirstPlayerLogo;

  @JsonKey(name: 'event_second_player_logo')
  final String? eventSecondPlayerLogo;

  @JsonKey(name: 'pointbypoint', defaultValue: [])
  final List<PointByPointModel> pointByPoint;

  @JsonKey(name: 'scores', defaultValue: [])
  final List<ScoreModel> scores;

  @JsonKey(name: 'statistics', defaultValue: [])
  final List<StatisticModel> statistics;

  factory MatchModel.fromJson(Map<String, dynamic> json) => _$MatchModelFromJson(json);

  Map<String, dynamic> toJson() => _$MatchModelToJson(this);
}
