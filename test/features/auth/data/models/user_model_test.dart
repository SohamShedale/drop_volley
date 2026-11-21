import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/features/auth/data/models/user_model.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_data.dart';

void main() {
  group('fromFirestore', () {
    test('should create UserModel from firestore map', () {
      // Arrange
      final map = TestData.userModel.toFirestore(isNewUser: true);

      // Act
      final result = UserModel.fromFirestore(map, TestData.userModel.id);

      // Assert
      expect(result, TestData.userModel);
    });
  });

  group('toFirestore', () {
    test('should return firestore map for existing user', () {
      // Arrange
      final user = TestData.userModel;

      // Act
      final result = user.toFirestore();

      // Assert
      expect(result['id'], user.id);
      expect(result['email'], user.email);
      expect(result['displayName'], user.displayName);
      expect(result['photoUrl'], user.photoUrl);
      expect(result['providerId'], user.providerId);
      expect(result['isEmailVerified'], user.isEmailVerified);
      expect(result['updatedAtMillis'], isA<int>());
      expect(result['lastLoginAtMillis'], isA<int>());
      expect(result.containsKey('createdAtMillis'), isFalse);
    });

    test('should include createdAtMillis for new user', () {
      // Arrange
      final user = TestData.userModel;

      // Act
      final result = user.toFirestore(isNewUser: true);

      // Assert
      expect(result['createdAtMillis'], user.createdAtMillis);
    });
  });

  group('toEntity', () {
    test('should convert google UserModel to UserEntity', () {
      // Arrange
      final model = TestData.userModel;

      // Act
      final result = model.toEntity();

      // Assert
      expect(result, TestData.user);
    });

    test('should map apple provider correctly', () {
      // Arrange
      final model = TestData.userModel.copyWith(providerId: 'apple.com');

      // Act
      final result = model.toEntity();

      // Assert
      expect(result.provider, AuthProviderType.apple);
    });

    test('should fallback to google provider for unmapped provider', () {
      // Arrange
      final model = TestData.userModel.copyWith(providerId: 'unmapped.com');

      // Act
      final result = model.toEntity();

      // Assert
      expect(result.provider, AuthProviderType.google);
    });

    test('should use email prefix when display name is null', () {
      // Arrange
      final model = TestData.userModel.copyWith(displayName: null, email: 'soham@gmail.com');

      // Act
      final result = model.toEntity();

      // Assert
      expect(result.displayName, 'soham');
    });

    test('should use Unknown display name and default provider when values are unknown', () {
      // Arrange
      final model = TestData.userModel.copyWith(displayName: null, email: null, providerId: 'github.com');

      // Act
      final result = model.toEntity();

      // Assert
      expect(result.displayName, 'Unknown');
      expect(result.provider, AuthProviderType.google);
    });
  });

  group('copyWith', () {
    test('should return new UserModel with updated values and preserve remaining values', () {
      // Arrange
      final original = TestData.userModel;

      // Act
      final result = original.copyWith(displayName: 'Roger Federer', isEmailVerified: false);

      // Assert
      expect(
        result,
        UserModel(
          id: original.id,
          email: original.email,
          displayName: 'Roger Federer',
          photoUrl: original.photoUrl,
          providerId: original.providerId,
          isEmailVerified: false,
          createdAtMillis: original.createdAtMillis,
        ),
      );

      expect(identical(result, original), isFalse);
    });
  });
}
