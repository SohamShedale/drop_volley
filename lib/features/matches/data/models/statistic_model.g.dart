// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistic_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StatisticModel _$StatisticModelFromJson(Map<String, dynamic> json) =>
    StatisticModel(
      playerKey: (json['player_key'] as num).toInt(),
      statPeriod: json['stat_period'] as String,
      statType: json['stat_type'] as String,
      statName: json['stat_name'] as String,
      statValue: json['stat_value'] as String?,
      statWon: (json['stat_won'] as num?)?.toInt(),
      statTotal: (json['stat_total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$StatisticModelToJson(StatisticModel instance) =>
    <String, dynamic>{
      'player_key': instance.playerKey,
      'stat_period': instance.statPeriod,
      'stat_type': instance.statType,
      'stat_name': instance.statName,
      'stat_value': instance.statValue,
      'stat_won': instance.statWon,
      'stat_total': instance.statTotal,
    };
