import 'package:json_annotation/json_annotation.dart';

part 'statistic_model.g.dart';

@JsonSerializable()
class StatisticModel {
  const StatisticModel({
    required this.playerKey,
    required this.statPeriod,
    required this.statType,
    required this.statName,
    required this.statValue,
    required this.statWon,
    required this.statTotal,
  });

  @JsonKey(name: 'player_key')
  final String playerKey;
  @JsonKey(name: 'stat_period')
  final String statPeriod;
  @JsonKey(name: 'stat_type')
  final String statType;
  @JsonKey(name: 'stat_name')
  final String statName;
  @JsonKey(name: 'stat_value')
  final String statValue;
  @JsonKey(name: 'stat_won')
  final int? statWon;
  @JsonKey(name: 'stat_total')
  final int? statTotal;

  factory StatisticModel.fromJson(Map<String, dynamic> json) => _$StatisticModelFromJson(json);

  Map<String, dynamic> toJson() => _$StatisticModelToJson(this);
}
