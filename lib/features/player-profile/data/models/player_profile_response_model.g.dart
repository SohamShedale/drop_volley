// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_profile_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlayerProfileResponseModel _$PlayerProfileResponseModelFromJson(
  Map<String, dynamic> json,
) => PlayerProfileResponseModel(
  success: (json['success'] as num).toInt(),
  result:
      (json['result'] as List<dynamic>?)
          ?.map((e) => PlayerProfileModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$PlayerProfileResponseModelToJson(
  PlayerProfileResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'result': instance.result?.map((e) => e.toJson()).toList(),
};
