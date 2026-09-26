import 'package:drop_volley/features/matches/data/models/point_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'point_by_point_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PointByPointModel {
  const PointByPointModel({
    required this.setNumber,
    required this.numberGame,
    required this.playerServed,
    required this.serveWinner,
    required this.serveLost,
    required this.score,
    required this.points,
  });

  @JsonKey(name: 'set_number')
  final String? setNumber;
  @JsonKey(name: 'number_game')
  final String? numberGame;
  @JsonKey(name: 'player_served')
  final String? playerServed;
  @JsonKey(name: 'serve_winner')
  final String? serveWinner;
  @JsonKey(name: 'serve_lost')
  final String? serveLost;
  @JsonKey(name: 'score')
  final String? score;
  @JsonKey(name: 'points')
  final List<PointModel> points;

  factory PointByPointModel.fromJson(Map<String, dynamic> json) => _$PointByPointModelFromJson(json);

  Map<String, dynamic> toJson() => _$PointByPointModelToJson(this);
}
