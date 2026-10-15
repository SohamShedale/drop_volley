// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_tournaments_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlayerTournamentsModel _$PlayerTournamentsModelFromJson(
  Map<String, dynamic> json,
) => PlayerTournamentsModel(
  name: json['name'] as String,
  season: json['season'] as String,
  type: json['type'] as String,
  surface: json['surface'] as String,
  prize: json['prize'] as String,
);

Map<String, dynamic> _$PlayerTournamentsModelToJson(
  PlayerTournamentsModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'season': instance.season,
  'type': instance.type,
  'surface': instance.surface,
  'prize': instance.prize,
};
