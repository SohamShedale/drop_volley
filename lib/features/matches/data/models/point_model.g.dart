// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'point_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PointModel _$PointModelFromJson(Map<String, dynamic> json) => PointModel(
  numberPoint: json['number_point'] as String,
  score: json['score'] as String,
  breakPoint: json['break_point'] as String?,
  setPoint: json['set_point'] as String?,
  matchPoint: json['match_point'] as String?,
);

Map<String, dynamic> _$PointModelToJson(PointModel instance) =>
    <String, dynamic>{
      'number_point': instance.numberPoint,
      'score': instance.score,
      'break_point': instance.breakPoint,
      'set_point': instance.setPoint,
      'match_point': instance.matchPoint,
    };
