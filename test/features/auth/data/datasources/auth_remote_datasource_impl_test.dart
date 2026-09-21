import 'package:drop_volley/features/auth/data/datasources/auth_remote_datasource_impl.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../mocks/firebase/mock_facebook_auth.dart';
import '../../../../mocks/firebase/mock_firebase_auth.dart';
import '../../../../mocks/firebase/mock_firestore.dart';
import '../../../../mocks/firebase/mock_google_sign_in.dart';
import '../../../../mocks/mock_logger.dart';

void main() {
  late MockFirebaseAuth firebaseAuth;
  late MockGoogleSignIn googleSignIn;
  late MockFacebookAuth facebookAuth;
  late MockFirestore firestore;
  late MockLogger logger;

  late AuthRemoteDatasourceImpl datasource;

  setUp(() {
    firebaseAuth = MockFirebaseAuth();
    googleSignIn = MockGoogleSignIn();
    facebookAuth = MockFacebookAuth();
    firestore = MockFirestore();
    logger = MockLogger();

    datasource = AuthRemoteDatasourceImpl(firebaseAuth, googleSignIn, facebookAuth, firestore, logger);
  });
}
