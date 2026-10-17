import 'package:json_annotation/json_annotation.dart';

part 'player_tournaments_model.g.dart';

@JsonSerializable()
class PlayerTournamentsModel {
  const PlayerTournamentsModel({
    required this.name,
    required this.season,
    required this.type,
    required this.surface,
    required this.prize,
  });

  @JsonKey(name: 'name')
  final String name;

  @JsonKey(name: 'season')
  final String season;

  @JsonKey(name: 'type')
  final String type;

  @JsonKey(name: 'surface')
  final String surface;

  @JsonKey(name: 'prize')
  final String prize;

  factory PlayerTournamentsModel.fromJson(Map<String, dynamic> json) => _$PlayerTournamentsModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlayerTournamentsModelToJson(this);
}
