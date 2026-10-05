import 'package:json_annotation/json_annotation.dart';

part 'rankings_model.g.dart';

@JsonSerializable(explicitToJson: true)
class RankingsModel {
  const RankingsModel({
    required this.place,
    required this.playerKey,
    required this.player,
    required this.league,
    required this.movement,
    required this.country,
    required this.points,
  });

  @JsonKey(name: 'place')
  final int place;
  @JsonKey(name: 'player_key')
  final int playerKey;
  @JsonKey(name: 'player')
  final String player;
  @JsonKey(name: 'league')
  final String league;
  @JsonKey(name: 'movement')
  final String movement;
  @JsonKey(name: 'country')
  final String country;
  @JsonKey(name: 'points')
  final String points;

  factory RankingsModel.fromJson(Map<String, dynamic> json) => _$RankingsModelFromJson(json);

  Map<String, dynamic> toJson() => _$RankingsModelToJson(this);
}
