// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MatchModel _$MatchModelFromJson(Map<String, dynamic> json) => MatchModel(
  eventKey: (json['event_key'] as num).toInt(),
  eventDate: DateTime.parse(json['event_date'] as String),
  eventTime: json['event_time'] as String,
  eventFirstPlayer: json['event_first_player'] as String,
  firstPlayerKey: (json['first_player_key'] as num).toInt(),
  eventSecondPlayer: json['event_second_player'] as String,
  secondPlayerKey: (json['second_player_key'] as num).toInt(),
  eventFinalResult: json['event_final_result'] as String,
  eventGameResult: json['event_game_result'] as String,
  eventServe: json['event_serve'] as String?,
  eventWinner: json['event_winner'] as String?,
  eventStatus: json['event_status'] as String,
  eventTypeType: json['event_type_type'] as String,
  tournamentName: json['tournament_name'] as String,
  tournamentKey: (json['tournament_key'] as num).toInt(),
  tournamentRound: json['tournament_round'] as String?,
  tournamentSeason: json['tournament_season'] as String,
  eventLive: json['event_live'] as String,
  eventQualification: json['event_qualification'] as String?,
  eventFirstPlayerLogo: json['event_first_player_logo'] as String?,
  eventSecondPlayerLogo: json['event_second_player_logo'] as String?,
  pointByPoint:
      (json['pointbypoint'] as List<dynamic>?)
          ?.map((e) => PointByPointModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  scores:
      (json['scores'] as List<dynamic>?)
          ?.map((e) => ScoreModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  statistics:
      (json['statistics'] as List<dynamic>?)
          ?.map((e) => StatisticModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$MatchModelToJson(MatchModel instance) =>
    <String, dynamic>{
      'event_key': instance.eventKey,
      'event_date': instance.eventDate.toIso8601String(),
      'event_time': instance.eventTime,
      'event_first_player': instance.eventFirstPlayer,
      'first_player_key': instance.firstPlayerKey,
      'event_second_player': instance.eventSecondPlayer,
      'second_player_key': instance.secondPlayerKey,
      'event_final_result': instance.eventFinalResult,
      'event_game_result': instance.eventGameResult,
      'event_serve': instance.eventServe,
      'event_winner': instance.eventWinner,
      'event_status': instance.eventStatus,
      'event_type_type': instance.eventTypeType,
      'tournament_name': instance.tournamentName,
      'tournament_key': instance.tournamentKey,
      'tournament_round': instance.tournamentRound,
      'tournament_season': instance.tournamentSeason,
      'event_live': instance.eventLive,
      'event_qualification': instance.eventQualification,
      'event_first_player_logo': instance.eventFirstPlayerLogo,
      'event_second_player_logo': instance.eventSecondPlayerLogo,
      'pointbypoint': instance.pointByPoint.map((e) => e.toJson()).toList(),
      'scores': instance.scores.map((e) => e.toJson()).toList(),
      'statistics': instance.statistics.map((e) => e.toJson()).toList(),
    };
