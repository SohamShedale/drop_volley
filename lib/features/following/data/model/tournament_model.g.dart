// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tournament_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TournamentModel _$TournamentModelFromJson(Map<String, dynamic> json) =>
    TournamentModel(
      tournamentKey: (json['tournament_key'] as num).toInt(),
      tournamentName: json['tournament_name'] as String,
      eventTypeKey: (json['event_type_key'] as num).toInt(),
      eventTypeType: json['event_type_type'] as String,
      tournamentSourface: json['tournament_sourface'] as String?,
    );

Map<String, dynamic> _$TournamentModelToJson(TournamentModel instance) =>
    <String, dynamic>{
      'tournament_key': instance.tournamentKey,
      'tournament_name': instance.tournamentName,
      'event_type_key': instance.eventTypeKey,
      'event_type_type': instance.eventTypeType,
      'tournament_sourface': instance.tournamentSourface,
    };
