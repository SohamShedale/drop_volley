import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/data/models/user_model.dart';
import 'package:drop_volley/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/test_data.dart';
import '../../../../mocks/auth/mock_auth_remote_datasource.dart';

void main() {
  late MockAuthRemoteDatasource remoteDatasource;
  late AuthRepositoryImpl repository;

  setUp(() {
    remoteDatasource = MockAuthRemoteDatasource();
    repository = AuthRepositoryImpl(remoteDatasource);
  });

  group('signIn', () {
    test('should return Success<UserEntity> when datasource returns UserModel', () async {
      // Arrange
      when(() => remoteDatasource.signIn(AuthProviderType.google)).thenAnswer((_) async => TestData.userModel);

      // Act
      final result = await repository.signIn(AuthProviderType.google);

      // Assert
      expect(result, isA<Success<UserEntity, Failure>>());

      final success = result as Success<UserEntity, Failure>;

      expect(success.data, TestData.user);

      verify(() => remoteDatasource.signIn(AuthProviderType.google)).called(1);

      verifyNoMoreInteractions(remoteDatasource);
    });

    test('should return AuthenticationFailure when datasource throws AuthenticationException', () async {
      // Arrange
      when(() => remoteDatasource.signIn(AuthProviderType.google)).thenThrow(const AuthenticationException());

      // Add
      final result = await repository.signIn(AuthProviderType.google);

      // Assert
      expect(result, isA<FailureResult<UserEntity, Failure>>());

      final failureResult = result as FailureResult<UserEntity, Failure>;

      expect(failureResult.failure, const AuthenticationFailure());

      verify(() => remoteDatasource.signIn(AuthProviderType.google)).called(1);

      verifyNoMoreInteractions(remoteDatasource);
    });
  });

  group('signInWithEmailAndPassword', () {
    const testEmail = 'reviewer@dropvolley.com';
    const testPassword = 'Password123!';

    test('should return Success<UserEntity> when datasource returns UserModel', () async {
      // Arrange
      when(
        () => remoteDatasource.signInWithEmailAndPassword(email: testEmail, password: testPassword),
      ).thenAnswer((_) async => TestData.userModel);

      // Act
      final result = await repository.signInWithEmailAndPassword(email: testEmail, password: testPassword);

      // Assert
      expect(result, isA<Success<UserEntity, Failure>>());

      final success = result as Success<UserEntity, Failure>;

      expect(success.data, TestData.user);

      verify(() => remoteDatasource.signInWithEmailAndPassword(email: testEmail, password: testPassword)).called(1);

      verifyNoMoreInteractions(remoteDatasource);
    });

    test('should return InvalidCredentialFailure when datasource throws InvalidCredentialException', () async {
      // Arrange
      when(
        () => remoteDatasource.signInWithEmailAndPassword(email: testEmail, password: testPassword),
      ).thenThrow(const InvalidCredentialException());

      // Act
      final result = await repository.signInWithEmailAndPassword(email: testEmail, password: testPassword);

      // Assert
      expect(result, isA<FailureResult<UserEntity, Failure>>());

      final failureResult = result as FailureResult<UserEntity, Failure>;

      expect(failureResult.failure, const InvalidCredentialFailure());

      verify(() => remoteDatasource.signInWithEmailAndPassword(email: testEmail, password: testPassword)).called(1);

      verifyNoMoreInteractions(remoteDatasource);
    });
  });

  group('authStateChanges', () {
    test('should map UserModel stream UserEntity stream', () async {
      // Arrange
      final authStateStream = Stream.value(TestData.userModel);

      when(() => remoteDatasource.authStateChanges()).thenAnswer((_) => authStateStream);

      // Act
      final result = repository.authStateChanges();

      // Assert
      await expectLater(result, emits(TestData.user));

      verify(() => remoteDatasource.authStateChanges()).called(1);

      verifyNoMoreInteractions(remoteDatasource);
    });

    test('should emit null when datasource emits null', () async {
      // Arrange
      final authStateStream = Stream<UserModel?>.value(null);

      when(() => remoteDatasource.authStateChanges()).thenAnswer((_) => authStateStream);

      // Act
      final result = repository.authStateChanges();

      // Assert
      await expectLater(result, emits(null));

      verify(() => remoteDatasource.authStateChanges()).called(1);

      verifyNoMoreInteractions(remoteDatasource);
    });
  });

  group('signOut', () {
    test('should return Success<void> when datasource signs out successfully', () async {
      // Arrange
      when(() => remoteDatasource.signOut()).thenAnswer((_) async => {});

      // Act
      final result = await repository.signOut();

      // Assert
      expect(result, const Success<void, Failure>(null));

      verify(() => remoteDatasource.signOut()).called(1);

      verifyNoMoreInteractions(remoteDatasource);
    });
  });

  group('deleteAccount', () {
    test('should return Success<void> when datasource delete account successfully', () async {
      // Arrange
      when(() => remoteDatasource.deleteAccount()).thenAnswer((_) async => {});

      // Act
      final result = await repository.deleteAccount();

      // Assert
      expect(result, const Success<void, Failure>(null));

      verify(() => remoteDatasource.deleteAccount()).called(1);

      verifyNoMoreInteractions(remoteDatasource);
    });
  });
}
