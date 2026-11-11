import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/firebase/firebase_auth_error_codes.dart';
import 'package:firebase_auth/firebase_auth.dart';

AppException mapFirebaseAuthException(FirebaseAuthException e) {
  switch (e.code) {
    case FirebaseAuthErrorCodes.network:
      return NoInternetException(message: e.message);

    case FirebaseAuthErrorCodes.invalidCredential:
    case FirebaseAuthErrorCodes.userNotFound:
    case FirebaseAuthErrorCodes.wrongPassword:
      return InvalidCredentialException(message: e.message);

    case FirebaseAuthErrorCodes.accountExists:
      return AccountExistsException(message: e.message);

    case FirebaseAuthErrorCodes.userDisabled:
      return AuthenticationException(message: e.message);

    case FirebaseAuthErrorCodes.requiresRecentLogin:
      return SessionExpiredException(message: e.message);

    default:
      return AuthenticationException(message: e.message);
  }
}
