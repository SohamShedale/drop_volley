import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../mocks/auth/mock_auth_repository.dart';

void main() {
  late MockAuthRepository mockAuthRepository;
  late SignOutUsecase signOutUsecase;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    signOutUsecase = SignOutUsecase(mockAuthRepository);
  });

  group('SignOutUsecase', () {
    test('should return repository result when sign out succeeds', () async {
      // Arrange
      const successResult = Result<void, Failure>.success(null);

      when(() => mockAuthRepository.signOut()).thenAnswer((_) async => successResult);

      // Act
      final result = await signOutUsecase();

      // Assert
      expect(result, successResult);

      verify(() => mockAuthRepository.signOut()).called(1);
      verifyNoMoreInteractions(mockAuthRepository);
    });
  });
}
