import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/core/network/safe_call.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('safeCall', () {
    test('should return Success when api call succeeds', () async {
      // Arrange
      Future<String> apiCall() async => 'Success';

      // Act
      final result = await safeCall(apiCall);

      // Assert
      expect(result, isA<Success<String, Failure>>());

      final success = result as Success<String, Failure>;

      expect(success.data, 'Success');
    });

    test('should return AuthenticationFailure when AuthenticationException is thrown', () async {
      // Arrange
      Future<void> apiCall() async {
        throw const AuthenticationException();
      }

      // Act
      final result = await safeCall(apiCall);

      // Assert
      expect(result, isA<FailureResult<void, Failure>>());

      final failureResult = result as FailureResult<void, Failure>;

      expect(failureResult.failure, const AuthenticationFailure());
    });
  });
}
