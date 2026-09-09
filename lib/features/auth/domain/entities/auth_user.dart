import 'package:drop_volley/core/constants/app_enums.dart';

class AuthUser {
  const AuthUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.photoUrl,
    required this.isEmailVerified,
    required this.provider,
  });

  final String id;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final bool isEmailVerified;
  final AuthProvider provider;
}
