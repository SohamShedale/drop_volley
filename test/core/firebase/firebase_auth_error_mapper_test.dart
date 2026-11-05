import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/firebase/firebase_auth_error_codes.dart';
import 'package:drop_volley/core/firebase/firebase_auth_error_mapper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('mapFirebaseAuthException', () {
    test('maps invalid-credential and preserves message', () {
      const message = 'The supplied auth credential is incorrect, malformed or has expired.';
      final exception = FirebaseAuthException(code: FirebaseAuthErrorCodes.invalidCredential, message: message);

      final result = mapFirebaseAuthException(exception);

      expect(result, isA<InvalidCredentialException>());
      expect(result.message, message);
    });

    test('maps wrong-password and preserves message', () {
      const message = 'Wrong password entered.';
      final exception = FirebaseAuthException(code: FirebaseAuthErrorCodes.wrongPassword, message: message);

      final result = mapFirebaseAuthException(exception);

      expect(result, isA<InvalidCredentialException>());
      expect(result.message, message);
    });

    test('maps user-not-found and preserves message', () {
      const message = 'No user found for that email.';
      final exception = FirebaseAuthException(code: FirebaseAuthErrorCodes.userNotFound, message: message);

      final result = mapFirebaseAuthException(exception);

      expect(result, isA<InvalidCredentialException>());
      expect(result.message, message);
    });

    test('maps network error and preserves message', () {
      const message = 'Network connection failed.';
      final exception = FirebaseAuthException(code: FirebaseAuthErrorCodes.network, message: message);

      final result = mapFirebaseAuthException(exception);

      expect(result, isA<NoInternetException>());
      expect(result.message, message);
    });

    test('maps account-exists and preserves message', () {
      const message = 'Account exists with different credential.';
      final exception = FirebaseAuthException(code: FirebaseAuthErrorCodes.accountExists, message: message);

      final result = mapFirebaseAuthException(exception);

      expect(result, isA<AccountExistsException>());
      expect(result.message, message);
    });

    test('maps default/unknown code to AuthenticationException with message', () {
      const message = 'Some internal auth error.';
      final exception = FirebaseAuthException(code: 'unknown-code', message: message);

      final result = mapFirebaseAuthException(exception);

      expect(result, isA<AuthenticationException>());
      expect(result.message, message);
    });
  });
}
