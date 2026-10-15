import 'package:drop_volley/features/following/data/model/tournament_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tournament_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TournamentResponseModel {
  const TournamentResponseModel({required this.success, this.result});

  @JsonKey(name: 'success')
  final int success;

  @JsonKey(name: 'result', defaultValue: [])
  final List<TournamentModel>? result;

  factory TournamentResponseModel.fromJson(Map<String, dynamic> json) => _$TournamentResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$TournamentResponseModelToJson(this);
}
