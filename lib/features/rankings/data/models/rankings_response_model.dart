import 'package:drop_volley/features/rankings/data/models/rankings_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rankings_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class RankingsResponseModel {
  const RankingsResponseModel({required this.success, this.result});

  @JsonKey(name: 'success')
  final int success;

  @JsonKey(name: 'result', defaultValue: [])
  final List<RankingsModel>? result;

  factory RankingsResponseModel.fromJson(Map<String, dynamic> json) => _$RankingsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RankingsResponseModelToJson(this);
}
