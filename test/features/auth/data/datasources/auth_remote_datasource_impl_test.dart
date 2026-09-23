import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/firebase/firebase_auth_error_codes.dart';
import 'package:drop_volley/core/firebase/firebase_collection_names.dart';
import 'package:drop_volley/features/auth/data/datasources/auth_remote_datasource_impl.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/firebase_user_stub.dart';
import '../../../../helpers/google_sign_in_stub.dart';
import '../../../../helpers/test_data.dart';
import '../../../../mocks/auth/mock_apple_sign_in_service.dart';
import '../../../../mocks/firebase/mock_facebook_auth.dart';
import '../../../../mocks/firebase/mock_firebase.dart';
import '../../../../mocks/firebase/mock_firebase_auth.dart';
import '../../../../mocks/firebase/mock_google_sign_in.dart';
import '../../../../mocks/mock_logger.dart';

void main() {
  late MockFirebaseAuth firebaseAuth;
  late MockGoogleSignIn googleSignIn;
  late MockFacebookAuth facebookAuth;
  late MockAppleSignInService appleSignInService;
  late FakeFirebaseFirestore firestore;
  late MockLogger logger;

  late AuthRemoteDatasourceImpl datasource;

  setUpAll(() {
    registerFallbackValue(AuthCredential(providerId: '', signInMethod: ''));
  });

  setUp(() {
    firebaseAuth = MockFirebaseAuth();
    googleSignIn = MockGoogleSignIn();
    facebookAuth = MockFacebookAuth();
    appleSignInService = MockAppleSignInService();
    firestore = FakeFirebaseFirestore();
    logger = MockLogger();

    datasource = AuthRemoteDatasourceImpl(
      firebaseAuth,
      googleSignIn,
      facebookAuth,
      appleSignInService,
      firestore,
      logger,
    );
  });

  group('signIn - Google', () {
    test('returns UserModel when google sign in succeeds', () async {
      // Arrange
      final account = MockGoogleSignInAccount();
      final authentication = MockGoogleSignInAuthentication();

      final firebaseUser = MockUser();
      final metadata = MockUserMetadata();
      final provider = MockUserInfo();

      final userCredential = MockUserCredential();
      final additionalUserInfo = MockAdditionalUserInfo();

      GoogleSignInStub.initialize(googleSignIn);

      when(() => googleSignIn.authenticate()).thenAnswer((_) async => account);
      when(() => account.authentication).thenReturn(authentication);
      when(() => authentication.idToken).thenReturn('google-id-token');

      FirebaseUserStub.stub(user: firebaseUser, metadata: metadata, provider: provider);

      when(() => userCredential.user).thenReturn(firebaseUser);
      when(() => userCredential.additionalUserInfo).thenReturn(additionalUserInfo);
      when(() => additionalUserInfo.isNewUser).thenReturn(true);
      when(() => firebaseAuth.signInWithCredential(any())).thenAnswer((_) async => userCredential);

      final result = await datasource.signIn(AuthProviderType.google);

      expect(result, TestData.userModel);

      final snapshot = await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(TestData.userModel.id)
          .get();

      expect(snapshot.exists, true);
      expect(snapshot.data()?['email'], TestData.userModel.email);

      verify(() => googleSignIn.initialize(serverClientId: AppConstants.googleServerClientId)).called(1);
      verify(() => googleSignIn.authenticate()).called(1);
      verify(() => firebaseAuth.signInWithCredential(any())).called(1);
    });

    test('throws UserCancelledException when user cancels google sign in', () async {
      // Arrange
      GoogleSignInStub.initialize(googleSignIn);

      when(
        () => googleSignIn.authenticate(),
      ).thenThrow(GoogleSignInException(code: GoogleSignInExceptionCode.canceled, description: 'User cancelled'));

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.google), throwsA(isA<UserCancelledException>()));

      verify(() => googleSignIn.authenticate()).called(1);
      verifyNever(() => firebaseAuth.signInWithCredential(any()));
    });

    test('throws mapped exception when firebase sign in fails', () async {
      // Arrange
      final account = MockGoogleSignInAccount();
      final authentication = MockGoogleSignInAuthentication();

      GoogleSignInStub.initialize(googleSignIn);

      when(() => googleSignIn.authenticate()).thenAnswer((_) async => account);

      when(() => account.authentication).thenReturn(authentication);

      when(() => authentication.idToken).thenReturn('google-token');

      when(
        () => firebaseAuth.signInWithCredential(any()),
      ).thenThrow(FirebaseAuthException(code: FirebaseAuthErrorCodes.invalidCredential));

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.google), throwsA(isA<InvalidCredentialException>()));

      verify(() => firebaseAuth.signInWithCredential(any())).called(1);
    });

    test('throws ServerException when firebase returns null user', () async {
      // Arrange
      final account = MockGoogleSignInAccount();
      final authentication = MockGoogleSignInAuthentication();
      final credential = MockUserCredential();

      GoogleSignInStub.initialize(googleSignIn);

      when(() => googleSignIn.authenticate()).thenAnswer((_) async => account);

      when(() => account.authentication).thenReturn(authentication);

      when(() => authentication.idToken).thenReturn('google-token');

      when(() => credential.user).thenReturn(null);

      when(() => firebaseAuth.signInWithCredential(any())).thenAnswer((_) async => credential);

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.google), throwsA(isA<ServerException>()));
    });

    test('throws ServerException when unexpected exception occurs', () async {
      // Arrange
      when(
        () => googleSignIn.initialize(serverClientId: AppConstants.googleServerClientId),
      ).thenThrow(Exception('Unexpected'));

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.google), throwsA(isA<ServerException>()));
    });
  });

  group('signin - Facebook', () {
    test('returns UserModel when facebook sign in succeeds', () async {
      // Arrange
      final loginResult = MockLoginResult();
      final accessToken = MockAccessToken();

      final firebaseUser = MockUser();
      final metadata = MockUserMetadata();
      final provider = MockUserInfo();

      final userCredential = MockUserCredential();
      final additionalUserInfo = MockAdditionalUserInfo();

      FirebaseUserStub.stub(user: firebaseUser, metadata: metadata, provider: provider, model: TestData.userModel);

      when(() => loginResult.status).thenReturn(LoginStatus.success);

      when(() => loginResult.accessToken).thenReturn(accessToken);

      when(() => accessToken.tokenString).thenReturn('facebook-token');

      when(() => userCredential.user).thenReturn(firebaseUser);

      when(() => userCredential.additionalUserInfo).thenReturn(additionalUserInfo);

      when(() => additionalUserInfo.isNewUser).thenReturn(true);

      when(() => facebookAuth.login()).thenAnswer((_) async => loginResult);

      when(() => firebaseAuth.signInWithCredential(any())).thenAnswer((_) async => userCredential);

      // Act
      final result = await datasource.signIn(AuthProviderType.facebook);

      // Assert
      expect(result, TestData.userModel);

      final snapshot = await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(TestData.userModel.id)
          .get();

      expect(snapshot.exists, true);

      verify(() => facebookAuth.login()).called(1);

      verify(() => firebaseAuth.signInWithCredential(any())).called(1);
    });

    test('throws UserCancelledException when facebook login is cancelled', () async {
      // Arrange
      final loginResult = MockLoginResult();

      when(() => loginResult.status).thenReturn(LoginStatus.cancelled);

      when(() => facebookAuth.login()).thenAnswer((_) async => loginResult);

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.facebook), throwsA(isA<UserCancelledException>()));

      verify(() => facebookAuth.login()).called(1);

      verifyNever(() => firebaseAuth.signInWithCredential(any()));
    });

    test('throws ServerException when facebook login fails', () async {
      // Arrange
      final loginResult = MockLoginResult();

      when(() => loginResult.status).thenReturn(LoginStatus.failed);

      when(() => facebookAuth.login()).thenAnswer((_) async => loginResult);

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.facebook), throwsA(isA<ServerException>()));
    });

    test('throws ServerException when facebook access token is null', () async {
      // Arrange
      final loginResult = MockLoginResult();

      when(() => loginResult.status).thenReturn(LoginStatus.success);

      when(() => loginResult.accessToken).thenReturn(null);

      when(() => facebookAuth.login()).thenAnswer((_) async => loginResult);

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.facebook), throwsA(isA<ServerException>()));

      verifyNever(() => firebaseAuth.signInWithCredential(any()));
    });

    test('throws mapped exception when firebase authentication fails', () async {
      // Arrange
      final loginResult = MockLoginResult();
      final accessToken = MockAccessToken();

      when(() => loginResult.status).thenReturn(LoginStatus.success);

      when(() => loginResult.accessToken).thenReturn(accessToken);

      when(() => accessToken.tokenString).thenReturn('facebook-token');

      when(() => facebookAuth.login()).thenAnswer((_) async => loginResult);

      when(
        () => firebaseAuth.signInWithCredential(any()),
      ).thenThrow(FirebaseAuthException(code: FirebaseAuthErrorCodes.invalidCredential));

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.facebook), throwsA(isA<InvalidCredentialException>()));
    });

    test('throws ServerException when firebase returns null user', () async {
      // Arrange
      final loginResult = MockLoginResult();
      final accessToken = MockAccessToken();
      final userCredential = MockUserCredential();

      when(() => loginResult.status).thenReturn(LoginStatus.success);

      when(() => loginResult.accessToken).thenReturn(accessToken);

      when(() => accessToken.tokenString).thenReturn('facebook-token');

      when(() => facebookAuth.login()).thenAnswer((_) async => loginResult);

      when(() => userCredential.user).thenReturn(null);

      when(() => firebaseAuth.signInWithCredential(any())).thenAnswer((_) async => userCredential);

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.facebook), throwsA(isA<ServerException>()));
    });

    test('throws ServerException when unexpected exception occurs', () async {
      // Arrange
      when(() => facebookAuth.login()).thenThrow(Exception('Unexpected'));

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.facebook), throwsA(isA<ServerException>()));
    });
  });

  group('signIn - Apple', () {
    test('returns UserModel when apple sign in succeeds', () async {
      // Arrange
      final appleCredential = MockAuthorizationCredentialAppleID();

      final user = MockUser();
      final metadata = MockUserMetadata();
      final provider = MockUserInfo();

      final userCredential = MockUserCredential();
      final additionalUserInfo = MockAdditionalUserInfo();

      FirebaseUserStub.stub(user: user, metadata: metadata, provider: provider, model: TestData.userModel);

      when(() => user.displayName).thenReturn(TestData.userModel.displayName);

      when(() => appleCredential.identityToken).thenReturn('token');

      when(() => appleCredential.givenName).thenReturn(null);

      when(() => appleCredential.familyName).thenReturn(null);

      when(
        () => appleSignInService.getCredential(
          scopes: any(named: 'scopes'),
          nonce: any(named: 'nonce'),
        ),
      ).thenAnswer((_) async => appleCredential);

      when(() => userCredential.user).thenReturn(user);

      when(() => userCredential.additionalUserInfo).thenReturn(additionalUserInfo);

      when(() => additionalUserInfo.isNewUser).thenReturn(true);

      when(() => firebaseAuth.signInWithCredential(any())).thenAnswer((_) async => userCredential);

      when(() => firebaseAuth.currentUser).thenReturn(user);

      // Act
      final result = await datasource.signIn(AuthProviderType.apple);

      // Assert
      expect(result, TestData.userModel);

      verify(
        () => appleSignInService.getCredential(
          scopes: any(named: 'scopes'),
          nonce: any(named: 'nonce'),
        ),
      ).called(1);

      verify(() => firebaseAuth.signInWithCredential(any())).called(1);

      verifyNever(() => user.updateDisplayName(any()));

      verifyNever(() => user.reload());
    });

    test('updates display name on first apple sign in', () async {
      // Arrange
      final appleCredential = MockAuthorizationCredentialAppleID();

      final user = MockUser();
      final metadata = MockUserMetadata();
      final provider = MockUserInfo();

      final userCredential = MockUserCredential();
      final additionalUserInfo = MockAdditionalUserInfo();

      FirebaseUserStub.stub(user: user, metadata: metadata, provider: provider, model: TestData.userModel);

      when(() => user.displayName).thenReturn(null);

      when(() => user.updateDisplayName(any())).thenAnswer((_) async {});

      when(() => user.reload()).thenAnswer((_) async {});

      when(() => appleCredential.identityToken).thenReturn('token');

      when(() => appleCredential.givenName).thenReturn('Soham');

      when(() => appleCredential.familyName).thenReturn('Shedale');

      when(
        () => appleSignInService.getCredential(
          scopes: any(named: 'scopes'),
          nonce: any(named: 'nonce'),
        ),
      ).thenAnswer((_) async => appleCredential);

      when(() => userCredential.user).thenReturn(user);

      when(() => userCredential.additionalUserInfo).thenReturn(additionalUserInfo);

      when(() => additionalUserInfo.isNewUser).thenReturn(true);

      when(() => firebaseAuth.signInWithCredential(any())).thenAnswer((_) async => userCredential);

      when(() => firebaseAuth.currentUser).thenReturn(user);

      // Act
      await datasource.signIn(AuthProviderType.apple);

      // Assert
      verify(() => user.updateDisplayName('Soham Shedale')).called(1);

      verify(() => user.reload()).called(1);
    });

    test('throws UserCancelledException when apple sign in is cancelled', () async {
      // Arrange
      when(
        () => appleSignInService.getCredential(
          scopes: any(named: 'scopes'),
          nonce: any(named: 'nonce'),
        ),
      ).thenThrow(const UserCancelledException());

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.apple), throwsA(isA<UserCancelledException>()));

      verify(
        () => appleSignInService.getCredential(
          scopes: any(named: 'scopes'),
          nonce: any(named: 'nonce'),
        ),
      ).called(1);

      verifyNever(() => firebaseAuth.signInWithCredential(any()));
    });

    test('throws mapped exception when firebase throws during apple sign in', () async {
      // Arrange
      final appleCredential = MockAuthorizationCredentialAppleID();

      when(() => appleCredential.identityToken).thenReturn('token');

      when(
        () => appleSignInService.getCredential(
          scopes: any(named: 'scopes'),
          nonce: any(named: 'nonce'),
        ),
      ).thenAnswer((_) async => appleCredential);

      when(
        () => firebaseAuth.signInWithCredential(any()),
      ).thenThrow(FirebaseAuthException(code: FirebaseAuthErrorCodes.invalidCredential));

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.apple), throwsA(isA<InvalidCredentialException>()));

      verify(() => firebaseAuth.signInWithCredential(any())).called(1);
    });

    test('throws ServerException when firebase returns null user for apple sign in', () async {
      // Arrange
      final appleCredential = MockAuthorizationCredentialAppleID();

      final credential = MockUserCredential();
      final additionalUserInfo = MockAdditionalUserInfo();

      when(() => appleCredential.identityToken).thenReturn('token');

      when(
        () => appleSignInService.getCredential(
          scopes: any(named: 'scopes'),
          nonce: any(named: 'nonce'),
        ),
      ).thenAnswer((_) async => appleCredential);

      when(() => credential.user).thenReturn(null);

      when(() => credential.additionalUserInfo).thenReturn(additionalUserInfo);

      when(() => firebaseAuth.signInWithCredential(any())).thenAnswer((_) async => credential);

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.apple), throwsA(isA<ServerException>()));
    });

    test('throws ServerException when unexpected exception occurs during apple sign in', () async {
      // Arrange
      when(
        () => appleSignInService.getCredential(
          scopes: any(named: 'scopes'),
          nonce: any(named: 'nonce'),
        ),
      ).thenThrow(Exception('Unexpected'));

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.apple), throwsA(isA<ServerException>()));
    });
  });

  group('authStateChanges', () {
    test('emits UserModel when Firebase emits User', () async {
      // Arrange

      final user = MockUser();
      final metadata = MockUserMetadata();
      final provider = MockUserInfo();

      when(() => user.uid).thenReturn(TestData.userModel.id);
      when(() => user.email).thenReturn(TestData.userModel.email);
      when(() => user.displayName).thenReturn(TestData.userModel.displayName);
      when(() => user.photoURL).thenReturn(TestData.userModel.photoUrl);
      when(() => user.emailVerified).thenReturn(TestData.userModel.isEmailVerified);

      when(() => user.metadata).thenReturn(metadata);
      when(
        () => metadata.creationTime,
      ).thenReturn(DateTime.fromMillisecondsSinceEpoch(TestData.userModel.createdAtMillis));

      when(() => provider.providerId).thenReturn(TestData.userModel.providerId);
      when(() => user.providerData).thenReturn([provider]);

      when(() => firebaseAuth.authStateChanges()).thenAnswer((_) => Stream.value(user));

      // Act
      final stream = datasource.authStateChanges();

      // Assert
      await expectLater(stream, emits(TestData.userModel));

      verify(() => firebaseAuth.authStateChanges()).called(1);
    });

    test('emits null when Firebase emits null', () async {
      // Arrange
      when(() => firebaseAuth.authStateChanges()).thenAnswer((_) => Stream.value(null));

      // Act
      final stream = datasource.authStateChanges();

      // Assert
      await expectLater(stream, emits(null));

      verify(() => firebaseAuth.authStateChanges()).called(1);
    });
  });

  group('signOut', () {
    test('signs out from all providers', () async {
      // Arrange
      when(() => googleSignIn.signOut()).thenAnswer((_) async {});
      when(() => facebookAuth.logOut()).thenAnswer((_) async {});
      when(() => firebaseAuth.signOut()).thenAnswer((_) async {});

      // Act
      await datasource.signOut();

      // Assert
      verify(() => googleSignIn.signOut()).called(1);
      verify(() => facebookAuth.logOut()).called(1);
      verify(() => firebaseAuth.signOut()).called(1);

      verifyNoMoreInteractions(googleSignIn);
      verifyNoMoreInteractions(facebookAuth);
      verifyNoMoreInteractions(firebaseAuth);
    });
  });

  group('deleteAccount', () {
    test('throws AuthenticationException when current user is null', () {
      // Arrange
      when(() => firebaseAuth.currentUser).thenReturn(null);

      // Act & Assert
      expect(datasource.deleteAccount, throwsA(isA<AuthenticationException>()));

      verify(() => firebaseAuth.currentUser).called(1);
      verifyNoMoreInteractions(firebaseAuth);
    });

    test('deletes firestore document and firebase user successfully', () async {
      // Arrange
      final user = MockUser();

      when(() => firebaseAuth.currentUser).thenReturn(user);

      when(() => user.uid).thenReturn(TestData.userModel.id);

      when(() => user.delete()).thenAnswer((_) async {});

      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(TestData.userModel.id).set({
        'name': 'Soham',
      });

      // Act
      await datasource.deleteAccount();

      // Assert
      final snapshot = await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(TestData.userModel.id)
          .get();

      expect(snapshot.exists, false);

      verify(() => firebaseAuth.currentUser).called(1);
      verify(() => user.uid).called(1);
      verify(() => user.delete()).called(1);

      verifyNoMoreInteractions(firebaseAuth);
      verifyNoMoreInteractions(user);
    });

    test('throws mapped exception when firebase delete throws FirebaseAuthException', () async {
      // Arrange
      final user = MockUser();

      when(() => firebaseAuth.currentUser).thenReturn(user);

      when(() => user.uid).thenReturn(TestData.userModel.id);

      when(() => user.delete()).thenThrow(FirebaseAuthException(code: 'requires-recent-login'));

      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(TestData.userModel.id).set({
        'name': 'Soham',
      });

      // Act & Assert
      await expectLater(datasource.deleteAccount, throwsA(isA<SessionExpiredException>()));

      verify(() => firebaseAuth.currentUser).called(1);
      verify(() => user.uid).called(1);
      verify(() => user.delete()).called(1);
    });

    test('throws ServerException when unexpected exception occurs', () async {
      // Arrange
      final user = MockUser();

      when(() => firebaseAuth.currentUser).thenReturn(user);

      when(() => user.uid).thenReturn(TestData.userModel.id);

      when(() => user.delete()).thenThrow(Exception('Unexpected'));

      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(TestData.userModel.id).set({
        'name': 'Soham',
      });

      // Act & Assert
      await expectLater(datasource.deleteAccount, throwsA(isA<ServerException>()));

      verify(() => firebaseAuth.currentUser).called(1);
      verify(() => user.uid).called(1);
      verify(() => user.delete()).called(1);
    });
  });
}
