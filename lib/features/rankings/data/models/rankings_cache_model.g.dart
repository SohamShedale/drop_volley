// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rankings_cache_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RankingsCacheModel _$RankingsCacheModelFromJson(Map<String, dynamic> json) =>
    RankingsCacheModel(
      cachedAt: DateTime.parse(json['cachedAt'] as String),
      rankings: (json['rankings'] as List<dynamic>)
          .map((e) => RankingsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RankingsCacheModelToJson(RankingsCacheModel instance) =>
    <String, dynamic>{
      'cachedAt': instance.cachedAt.toIso8601String(),
      'rankings': instance.rankings,
    };
