import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';
import 'package:drop_volley/features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/test_data.dart';
import '../../../../mocks/auth/mock_auth_repository.dart';

void main() {
  late MockAuthRepository mockRepository;
  late SignInWithEmailUsecase signInWithEmailUsecase;

  const testEmail = 'reviewer@dropvolley.com';
  const testPassword = 'Password123!';

  setUp(() {
    mockRepository = MockAuthRepository();
    signInWithEmailUsecase = SignInWithEmailUsecase(mockRepository);
  });

  group('SignInWithEmailUsecase', () {
    test('should return Success<UserEntity> when repository returns success', () async {
      // Arrange
      final successResult = Result<UserEntity, Failure>.success(TestData.user);

      when(
        () => mockRepository.signInWithEmailAndPassword(email: testEmail, password: testPassword),
      ).thenAnswer((_) async => successResult);

      // Act
      final result = await signInWithEmailUsecase(email: testEmail, password: testPassword);

      // Assert
      switch (result) {
        case Success(:final data):
          expect(data, TestData.user);
        case FailureResult():
          fail('Expected Success but got FailureResult');
      }

      verify(() => mockRepository.signInWithEmailAndPassword(email: testEmail, password: testPassword)).called(1);
    });

    test('should return FailureResult when repository fails', () async {
      // Arrange
      const failureResult = Result<UserEntity, Failure>.failure(InvalidCredentialFailure());

      when(
        () => mockRepository.signInWithEmailAndPassword(email: testEmail, password: testPassword),
      ).thenAnswer((_) async => failureResult);

      // Act
      final result = await signInWithEmailUsecase(email: testEmail, password: testPassword);

      // Assert
      expect(result, failureResult);

      verify(() => mockRepository.signInWithEmailAndPassword(email: testEmail, password: testPassword)).called(1);
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
