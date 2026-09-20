import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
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

  @override
  List<Object?> get props => [id, email, displayName, photoUrl, isEmailVerified, provider, createdAt];
}
