import 'package:drop_volley/features/auth/data/services/apple_sign_in_service.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AppleSignInServiceImpl implements AppleSignInService {
  @override
  Future<AuthorizationCredentialAppleID> getCredential({
    required List<AppleIDAuthorizationScopes> scopes,
    required String nonce,
  }) {
    return SignInWithApple.getAppleIDCredential(scopes: scopes, nonce: nonce);
  }
}
