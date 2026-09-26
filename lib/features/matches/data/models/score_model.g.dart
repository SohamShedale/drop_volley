// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'score_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScoreModel _$ScoreModelFromJson(Map<String, dynamic> json) => ScoreModel(
  scoreFirst: json['score_first'] as String,
  scoreSecond: json['score_second'] as String,
  scoreSet: json['score_set'] as String,
);

Map<String, dynamic> _$ScoreModelToJson(ScoreModel instance) =>
    <String, dynamic>{
      'score_first': instance.scoreFirst,
      'score_second': instance.scoreSecond,
      'score_set': instance.scoreSet,
    };
