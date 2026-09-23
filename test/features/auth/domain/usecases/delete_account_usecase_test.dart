import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/usecases/delete_account_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../mocks/auth/mock_auth_repository.dart';

void main() {
  late MockAuthRepository mockAuthRepository;
  late DeleteAccountUsecase deleteAccountUsecase;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    deleteAccountUsecase = DeleteAccountUsecase(mockAuthRepository);
  });

  group('DeleteAccountUsecase', () {
    test('should return repository result when delete account succeeds', () async {
      // Arrange
      const successResult = Result<void, Failure>.success(null);

      when(() => mockAuthRepository.deleteAccount()).thenAnswer((_) async => successResult);

      // Act
      final result = await deleteAccountUsecase();

      // Assert
      expect(result, successResult);

      verify(() => mockAuthRepository.deleteAccount()).called(1);
      verifyNoMoreInteractions(mockAuthRepository);
    });
  });
}
