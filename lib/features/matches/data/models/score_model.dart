import 'package:json_annotation/json_annotation.dart';

part 'score_model.g.dart';

@JsonSerializable()
class ScoreModel {
  const ScoreModel({required this.scoreFirst, required this.scoreSecond, required this.scoreSet});

  @JsonKey(name: 'score_first')
  final String scoreFirst;
  @JsonKey(name: 'score_second')
  final String scoreSecond;
  @JsonKey(name: 'score_set')
  final String scoreSet;

  factory ScoreModel.fromJson(Map<String, dynamic> json) => _$ScoreModelFromJson(json);

  Map<String, dynamic> toJson() => _$ScoreModelToJson(this);
}
