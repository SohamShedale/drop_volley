// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'point_by_point_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PointByPointModel _$PointByPointModelFromJson(Map<String, dynamic> json) =>
    PointByPointModel(
      setNumber: json['set_number'] as String?,
      numberGame: json['number_game'] as String?,
      playerServed: json['player_served'] as String?,
      serveWinner: json['serve_winner'] as String?,
      serveLost: json['serve_lost'] as String?,
      score: json['score'] as String?,
      points: (json['points'] as List<dynamic>?)
          ?.map((e) => PointModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PointByPointModelToJson(PointByPointModel instance) =>
    <String, dynamic>{
      'set_number': instance.setNumber,
      'number_game': instance.numberGame,
      'player_served': instance.playerServed,
      'serve_winner': instance.serveWinner,
      'serve_lost': instance.serveLost,
      'score': instance.score,
      'points': instance.points?.map((e) => e.toJson()).toList(),
    };
