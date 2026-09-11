import 'package:drop_volley/core/constants/app_enums.dart';

class UserEntity {
  const UserEntity({
    required this.id,
    required this.email,
    required this.displayName,
    required this.photoUrl,
    required this.isEmailVerified,
    required this.provider,
    required this.createdAt,
  });

  final String id;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final bool isEmailVerified;
  final AuthProviderType provider;
  final DateTime createdAt;
}
