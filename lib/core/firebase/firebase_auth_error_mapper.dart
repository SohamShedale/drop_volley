import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/firebase/firebase_auth_error_codes.dart';
import 'package:firebase_auth/firebase_auth.dart';

AppException mapFirebaseAuthException(FirebaseAuthException e) {
  switch (e.code) {
    case FirebaseAuthErrorCodes.network:
      return const NoInternetException();

    case FirebaseAuthErrorCodes.invalidCredential:
      return const InvalidCredentialException();

    case FirebaseAuthErrorCodes.accountExists:
      return const AccountExistsException();

    case FirebaseAuthErrorCodes.userDisabled:
      return const AuthenticationException();

    case FirebaseAuthErrorCodes.requiresRecentLogin:
      return const SessionExpiredException();

    default:
      return const AuthenticationException();
  }
}
