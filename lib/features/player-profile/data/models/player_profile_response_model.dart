import 'package:drop_volley/features/player-profile/data/models/player_profile_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'player_profile_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PlayerProfileResponseModel {
  const PlayerProfileResponseModel({required this.success, this.result});

  @JsonKey(name: 'success')
  final int success;

  @JsonKey(name: 'result', defaultValue: [])
  final List<PlayerProfileModel>? result;

  factory PlayerProfileResponseModel.fromJson(Map<String, dynamic> json) => _$PlayerProfileResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlayerProfileResponseModelToJson(this);
}
