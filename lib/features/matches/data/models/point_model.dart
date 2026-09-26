import 'package:json_annotation/json_annotation.dart';

part 'point_model.g.dart';

@JsonSerializable()
class PointModel {
  const PointModel({
    required this.numberPoint,
    required this.score,
    required this.breakPoint,
    required this.setPoint,
    required this.matchPoint,
  });

  @JsonKey(name: 'number_point')
  final String numberPoint;
  @JsonKey(name: 'score')
  final String score;
  @JsonKey(name: 'break_point')
  final String? breakPoint;
  @JsonKey(name: 'set_point')
  final String? setPoint;
  @JsonKey(name: 'match_point')
  final String? matchPoint;

  factory PointModel.fromJson(Map<String, dynamic> json) => _$PointModelFromJson(json);

  Map<String, dynamic> toJson() => _$PointModelToJson(this);
}
