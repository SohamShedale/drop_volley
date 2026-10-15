// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlayerProfileModel _$PlayerProfileModelFromJson(Map<String, dynamic> json) =>
    PlayerProfileModel(
      playerKey: (json['player_key'] as num).toInt(),
      playerName: json['player_name'] as String,
      playerFullName: json['player_full_name'] as String,
      playerCountry: json['player_country'] as String,
      playerBday: json['player_bday'] as String,
      playerLogo: json['player_logo'] as String,
      stats:
          (json['stats'] as List<dynamic>?)
              ?.map((e) => PlayerStatsModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      tournaments:
          (json['tournaments'] as List<dynamic>?)
              ?.map(
                (e) =>
                    PlayerTournamentsModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );

Map<String, dynamic> _$PlayerProfileModelToJson(PlayerProfileModel instance) =>
    <String, dynamic>{
      'player_key': instance.playerKey,
      'player_name': instance.playerName,
      'player_full_name': instance.playerFullName,
      'player_country': instance.playerCountry,
      'player_bday': instance.playerBday,
      'player_logo': instance.playerLogo,
      'stats': instance.stats?.map((e) => e.toJson()).toList(),
      'tournaments': instance.tournaments?.map((e) => e.toJson()).toList(),
    };
