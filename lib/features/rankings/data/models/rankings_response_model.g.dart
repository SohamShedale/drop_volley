// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rankings_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RankingsResponseModel _$RankingsResponseModelFromJson(
  Map<String, dynamic> json,
) => RankingsResponseModel(
  success: (json['success'] as num).toInt(),
  result:
      (json['result'] as List<dynamic>?)
          ?.map((e) => RankingsModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$RankingsResponseModelToJson(
  RankingsResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'result': instance.result?.map((e) => e.toJson()).toList(),
};
