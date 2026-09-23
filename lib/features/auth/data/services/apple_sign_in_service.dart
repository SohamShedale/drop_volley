import 'package:sign_in_with_apple/sign_in_with_apple.dart';

abstract interface class AppleSignInService {
  Future<AuthorizationCredentialAppleID> getCredential({
    required List<AppleIDAuthorizationScopes> scopes,
    required String nonce,
  });
}
