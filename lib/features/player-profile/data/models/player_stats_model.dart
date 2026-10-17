import 'package:json_annotation/json_annotation.dart';

part 'player_stats_model.g.dart';

@JsonSerializable()
class PlayerStatsModel {
  const PlayerStatsModel({
    required this.season,
    required this.type,
    required this.rank,
    required this.titles,
    required this.matchesWon,
    required this.matchesLost,
    required this.hardWon,
    required this.hardLost,
    required this.clayWon,
    required this.clayLost,
    required this.grassWon,
    required this.grassLost,
  });

  @JsonKey(name: 'season')
  final String season;

  @JsonKey(name: 'type')
  final String type;

  @JsonKey(name: 'rank')
  final String rank;

  @JsonKey(name: 'titles')
  final String titles;

  @JsonKey(name: 'matches_won')
  final String matchesWon;

  @JsonKey(name: 'matches_lost')
  final String matchesLost;

  @JsonKey(name: 'hard_won')
  final String hardWon;

  @JsonKey(name: 'hard_lost')
  final String hardLost;

  @JsonKey(name: 'clay_won')
  final String clayWon;

  @JsonKey(name: 'clay_lost')
  final String clayLost;

  @JsonKey(name: 'grass_won')
  final String grassWon;

  @JsonKey(name: 'grass_lost')
  final String grassLost;

  factory PlayerStatsModel.fromJson(Map<String, dynamic> json) => _$PlayerStatsModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlayerStatsModelToJson(this);
}
