import 'package:drop_volley/features/auth/domain/usecases/auth_state_changes_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/test_data.dart';
import '../../../../mocks/auth/mock_auth_repository.dart';

void main() {
  late MockAuthRepository repository;
  late AuthStateChangesUsecase usecase;

  setUp(() {
    repository = MockAuthRepository();
    usecase = AuthStateChangesUsecase(repository);
  });

  group('AuthStateChangesUsecase', () {
    test('should return repository auth state stream', () async {
      // Arrange
      final authStateStream = Stream.value(TestData.user);

      when(() => repository.authStateChanges()).thenAnswer((_) => authStateStream);

      // Act
      final result = usecase();

      // Assert
      await expectLater(result, emitsInOrder([TestData.user]));

      verify(() => repository.authStateChanges()).called(1);
      verifyNoMoreInteractions(repository);
    });
  });
}
