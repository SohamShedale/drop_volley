import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:mocktail/mocktail.dart';

import '../mocks/firebase/mock_google_sign_in.dart';

abstract final class GoogleSignInStub {
  static void initialize(MockGoogleSignIn googleSignIn) {
    when(() => googleSignIn.initialize(serverClientId: AppConstants.googleServerClientId)).thenAnswer((_) async {});
  }
}
