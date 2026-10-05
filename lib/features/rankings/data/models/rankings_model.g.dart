// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rankings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RankingsModel _$RankingsModelFromJson(Map<String, dynamic> json) =>
    RankingsModel(
      place: (json['place'] as num).toInt(),
      playerKey: (json['player_key'] as num).toInt(),
      player: json['player'] as String,
      league: json['league'] as String,
      movement: json['movement'] as String,
      country: json['country'] as String,
      points: json['points'] as String,
    );

Map<String, dynamic> _$RankingsModelToJson(RankingsModel instance) =>
    <String, dynamic>{
      'place': instance.place,
      'player_key': instance.playerKey,
      'player': instance.player,
      'league': instance.league,
      'movement': instance.movement,
      'country': instance.country,
      'points': instance.points,
    };
