// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cached_fixture_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CachedFixtureModel _$CachedFixtureModelFromJson(Map<String, dynamic> json) =>
    CachedFixtureModel(
      cachedAt: DateTime.parse(json['cachedAt'] as String),
      response: MatchResponseModel.fromJson(
        json['response'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$CachedFixtureModelToJson(CachedFixtureModel instance) =>
    <String, dynamic>{
      'cachedAt': instance.cachedAt.toIso8601String(),
      'response': instance.response.toJson(),
    };
