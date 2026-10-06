// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tournament_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TournamentResponseModel _$TournamentResponseModelFromJson(
  Map<String, dynamic> json,
) => TournamentResponseModel(
  success: (json['success'] as num).toInt(),
  result:
      (json['result'] as List<dynamic>?)
          ?.map((e) => TournamentModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$TournamentResponseModelToJson(
  TournamentResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'result': instance.result?.map((e) => e.toJson()).toList(),
};
