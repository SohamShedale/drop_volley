import 'package:mocktail/mocktail.dart';

import '../mocks/firebase/mock_google_sign_in.dart';

abstract final class GoogleSignInStub {
  static void initialize(MockGoogleSignIn googleSignIn) {
    when(() => googleSignIn.initialize()).thenAnswer((_) async {});
  }
}
