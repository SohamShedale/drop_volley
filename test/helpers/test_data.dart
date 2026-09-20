import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/features/auth/data/models/user_model.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';

class TestData {
  TestData._();

  static final user = UserEntity(
    id: 'user_1',
    email: 'soham@example.com',
    displayName: 'Soham',
    photoUrl: 'https://example.com/profile.jpg',
    isEmailVerified: true,
    provider: AuthProviderType.google,
    createdAt: DateTime(2026, 1, 1),
  );

  static final userModel = UserModel(
    id: 'user_1',
    email: 'soham@example.com',
    displayName: 'Soham',
    photoUrl: 'https://example.com/profile.jpg',
    providerId: 'google.com',
    isEmailVerified: true,
    createdAtMillis: DateTime(2026, 1, 1).millisecondsSinceEpoch,
  );
}
