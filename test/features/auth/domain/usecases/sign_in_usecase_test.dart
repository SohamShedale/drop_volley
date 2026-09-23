import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';
import 'package:drop_volley/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/test_data.dart';
import '../../../../mocks/auth/mock_auth_repository.dart';

void main() {
  late MockAuthRepository mockRepository;
  late SignInUsecase signInUsecase;

  setUpAll(() {
    registerFallbackValue(AuthProviderType.google);
  });

  setUp(() {
    mockRepository = MockAuthRepository();
    signInUsecase = SignInUsecase(mockRepository);
  });

  group('SignInUsecase', () {
    test('should return Success<UserEntity> when repository returns success', () async {
      // Arrange
      final successResult = Result<UserEntity, Failure>.success(TestData.user);

      when(() => mockRepository.signIn(AuthProviderType.google)).thenAnswer((_) async => successResult);

      // Act
      final result = await signInUsecase(AuthProviderType.google);

      // Assert
      switch (result) {
        case Success(:final data):
          expect(data, TestData.user);
        case FailureResult():
          fail('Expected Success but got FailureResult');
      }

      verify(() => mockRepository.signIn(AuthProviderType.google)).called(1);
    });

    test('should forward provider to repository', () async {
      // Arrange
      when(() => mockRepository.signIn(any())).thenAnswer((_) async => Result.success(TestData.user));

      // Act
      await signInUsecase(AuthProviderType.google);

      // Assert
      verify(() => mockRepository.signIn(AuthProviderType.google)).called(1);

      verifyNoMoreInteractions(mockRepository);
    });
  });
}
