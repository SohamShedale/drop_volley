import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  const UserModel({
    required this.id,
    required this.email,
    required this.displayName,
    required this.photoUrl,
    required this.providerId,
    required this.isEmailVerified,
    required this.createdAtMillis,
  });

  final String id;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final String providerId;
  final bool isEmailVerified;
  final int createdAtMillis;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      email: email,
      displayName: displayName,
      photoUrl: photoUrl,
      isEmailVerified: isEmailVerified,
      provider: switch (providerId) {
        'google.com' => AuthProvider.google,
        'apple.com' => AuthProvider.apple,
        'facebook.com' => AuthProvider.facebook,
        _ => AuthProvider.unknown,
      },
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAtMillis),
    );
  }
}
