import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class MockUser extends Mock implements fb.User {}

class MockUserMetadata extends Mock implements fb.UserMetadata {}

class MockUserInfo extends Mock implements fb.UserInfo {}

class MockUserCredential extends Mock implements fb.UserCredential {}

class MockAdditionalUserInfo extends Mock implements fb.AdditionalUserInfo {}

class MockGoogleSignInAccount extends Mock implements GoogleSignInAccount {}

class MockGoogleSignInAuthentication extends Mock implements GoogleSignInAuthentication {}

class MockLoginResult extends Mock implements LoginResult {}

class MockAccessToken extends Mock implements AccessToken {}

class MockAuthorizationCredentialAppleID extends Mock implements AuthorizationCredentialAppleID {}

class MockOAuthCredential extends Mock implements fb.OAuthCredential {}
