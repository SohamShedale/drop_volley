import 'package:drop_volley/features/matches/data/models/match_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'match_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class MatchResponseModel {
  const MatchResponseModel({required this.success, required this.result});

  @JsonKey(name: 'success')
  final int success;
  @JsonKey(name: 'result')
  final List<MatchModel> result;

  factory MatchResponseModel.fromJson(Map<String, dynamic> json) => _$MatchResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$MatchResponseModelToJson(this);
}
