// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MatchResponseModel _$MatchResponseModelFromJson(Map<String, dynamic> json) =>
    MatchResponseModel(
      success: (json['success'] as num).toInt(),
      result:
          (json['result'] as List<dynamic>?)
              ?.map((e) => MatchModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$MatchResponseModelToJson(MatchResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'result': instance.result.map((e) => e.toJson()).toList(),
    };
