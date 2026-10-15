// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlayerStatsModel _$PlayerStatsModelFromJson(Map<String, dynamic> json) =>
    PlayerStatsModel(
      season: json['season'] as String,
      type: json['type'] as String,
      rank: json['rank'] as String,
      titles: json['titles'] as String,
      matchesWon: json['matches_won'] as String,
      matchesLost: json['matches_lost'] as String,
      hardWon: json['hard_won'] as String,
      hardLost: json['hard_lost'] as String,
      clayWon: json['clay_won'] as String,
      clayLost: json['clay_lost'] as String,
      grassWon: json['grass_won'] as String,
      grassLost: json['grass_lost'] as String,
    );

Map<String, dynamic> _$PlayerStatsModelToJson(PlayerStatsModel instance) =>
    <String, dynamic>{
      'season': instance.season,
      'type': instance.type,
      'rank': instance.rank,
      'titles': instance.titles,
      'matches_won': instance.matchesWon,
      'matches_lost': instance.matchesLost,
      'hard_won': instance.hardWon,
      'hard_lost': instance.hardLost,
      'clay_won': instance.clayWon,
      'clay_lost': instance.clayLost,
      'grass_won': instance.grassWon,
      'grass_lost': instance.grassLost,
    };
