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
    registerFallbackValue(LoginTracking.enabled);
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

      verify(() => googleSignIn.initialize()).called(1);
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
      when(() => googleSignIn.initialize()).thenThrow(Exception('Unexpected'));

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

      when(
        () => facebookAuth.login(
          permissions: any(named: 'permissions'),
          loginTracking: any(named: 'loginTracking'),
          nonce: any(named: 'nonce'),
        ),
      ).thenAnswer((_) async => loginResult);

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

      verify(
        () => facebookAuth.login(
          permissions: any(named: 'permissions'),
          loginTracking: any(named: 'loginTracking'),
          nonce: any(named: 'nonce'),
        ),
      ).called(1);

      verify(() => firebaseAuth.signInWithCredential(any())).called(1);
    });

    test('throws UserCancelledException when facebook login is cancelled', () async {
      // Arrange
      final loginResult = MockLoginResult();

      when(() => loginResult.status).thenReturn(LoginStatus.cancelled);

      when(
        () => facebookAuth.login(
          permissions: any(named: 'permissions'),
          loginTracking: any(named: 'loginTracking'),
          nonce: any(named: 'nonce'),
        ),
      ).thenAnswer((_) async => loginResult);

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.facebook), throwsA(isA<UserCancelledException>()));

      verify(
        () => facebookAuth.login(
          permissions: any(named: 'permissions'),
          loginTracking: any(named: 'loginTracking'),
          nonce: any(named: 'nonce'),
        ),
      ).called(1);

      verifyNever(() => firebaseAuth.signInWithCredential(any()));
    });

    test('throws ServerException when facebook login fails', () async {
      // Arrange
      final loginResult = MockLoginResult();

      when(() => loginResult.status).thenReturn(LoginStatus.failed);

      when(
        () => facebookAuth.login(
          permissions: any(named: 'permissions'),
          loginTracking: any(named: 'loginTracking'),
          nonce: any(named: 'nonce'),
        ),
      ).thenAnswer((_) async => loginResult);

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.facebook), throwsA(isA<ServerException>()));
    });

    test('throws ServerException when facebook access token is null', () async {
      // Arrange
      final loginResult = MockLoginResult();

      when(() => loginResult.status).thenReturn(LoginStatus.success);

      when(() => loginResult.accessToken).thenReturn(null);

      when(
        () => facebookAuth.login(
          permissions: any(named: 'permissions'),
          loginTracking: any(named: 'loginTracking'),
          nonce: any(named: 'nonce'),
        ),
      ).thenAnswer((_) async => loginResult);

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

      when(
        () => facebookAuth.login(
          permissions: any(named: 'permissions'),
          loginTracking: any(named: 'loginTracking'),
          nonce: any(named: 'nonce'),
        ),
      ).thenAnswer((_) async => loginResult);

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

      when(
        () => facebookAuth.login(
          permissions: any(named: 'permissions'),
          loginTracking: any(named: 'loginTracking'),
          nonce: any(named: 'nonce'),
        ),
      ).thenAnswer((_) async => loginResult);

      when(() => userCredential.user).thenReturn(null);

      when(() => firebaseAuth.signInWithCredential(any())).thenAnswer((_) async => userCredential);

      // Act & Assert
      await expectLater(() => datasource.signIn(AuthProviderType.facebook), throwsA(isA<ServerException>()));
    });

    test('throws ServerException when unexpected exception occurs', () async {
      // Arrange
      when(
        () => facebookAuth.login(
          permissions: any(named: 'permissions'),
          loginTracking: any(named: 'loginTracking'),
          nonce: any(named: 'nonce'),
        ),
      ).thenThrow(Exception('Unexpected'));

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

  group('signInWithEmailAndPassword', () {
    const testEmail = 'reviewer@dropvolley.com';
    const testPassword = 'Password123!';

    test('returns UserModel and updates existing Firestore doc when credentials match', () async {
      // Arrange
      final firebaseUser = MockUser();
      final metadata = MockUserMetadata();
      final provider = MockUserInfo();
      final userCredential = MockUserCredential();

      FirebaseUserStub.stub(user: firebaseUser, metadata: metadata, provider: provider, model: TestData.userModel);

      when(() => userCredential.user).thenReturn(firebaseUser);
      when(
        () => firebaseAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => userCredential);

      // Seed existing Firestore reviewer document
      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(TestData.userModel.id).set({
        'id': TestData.userModel.id,
        'email': testEmail,
        'displayName': 'Reviewer',
        'providerId': 'password',
        'isEmailVerified': true,
        'createdAtMillis': 12345678,
      });

      // Act
      final result = await datasource.signInWithEmailAndPassword(email: testEmail, password: testPassword);

      // Assert
      expect(result.id, TestData.userModel.id);
      expect(result.email, testEmail);

      final doc = await firestore.collection(FirebaseCollectionNames.usersCollection).doc(TestData.userModel.id).get();
      expect(doc.exists, true);
      expect(doc.data()?['lastLoginAtMillis'], isNotNull);

      verify(() => firebaseAuth.signInWithEmailAndPassword(email: testEmail, password: testPassword)).called(1);
    });

    test('signs out and throws AuthenticationException if user does not exist in Firestore', () async {
      // Arrange
      final firebaseUser = MockUser();
      final metadata = MockUserMetadata();
      final provider = MockUserInfo();
      final userCredential = MockUserCredential();

      FirebaseUserStub.stub(user: firebaseUser, metadata: metadata, provider: provider, model: TestData.userModel);

      when(() => userCredential.user).thenReturn(firebaseUser);
      when(
        () => firebaseAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => userCredential);
      when(() => firebaseAuth.signOut()).thenAnswer((_) async {});

      // Do NOT seed Firestore. User document does NOT exist.

      // Act & Assert
      await expectLater(
        () => datasource.signInWithEmailAndPassword(email: testEmail, password: testPassword),
        throwsA(isA<AuthenticationException>()),
      );

      // Verify sign out was called to ensure no dangling session
      verify(() => firebaseAuth.signOut()).called(1);

      // Verify no document was created in Firestore
      final doc = await firestore.collection(FirebaseCollectionNames.usersCollection).doc(TestData.userModel.id).get();
      expect(doc.exists, false);
    });

    test('throws InvalidCredentialException when firebase returns invalid-credential', () async {
      // Arrange
      when(
        () => firebaseAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(FirebaseAuthException(code: FirebaseAuthErrorCodes.invalidCredential));

      // Act & Assert
      await expectLater(
        () => datasource.signInWithEmailAndPassword(email: testEmail, password: testPassword),
        throwsA(isA<InvalidCredentialException>()),
      );
    });

    test('throws ServerException when firebase user is null', () async {
      // Arrange
      final userCredential = MockUserCredential();
      when(() => userCredential.user).thenReturn(null);

      when(
        () => firebaseAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => userCredential);

      // Act & Assert
      await expectLater(
        () => datasource.signInWithEmailAndPassword(email: testEmail, password: testPassword),
        throwsA(isA<ServerException>()),
      );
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

    test('still signs out of Firebase when a provider SDK sign-out fails', () async {
      when(() => googleSignIn.signOut()).thenThrow(Exception('provider unavailable'));
      when(() => facebookAuth.logOut()).thenAnswer((_) async {});
      when(() => firebaseAuth.signOut()).thenAnswer((_) async {});

      await datasource.signOut();

      verify(() => googleSignIn.signOut()).called(1);
      verify(() => facebookAuth.logOut()).called(1);
      verify(() => firebaseAuth.signOut()).called(1);
    });
  });

  group('deleteAccount', () {
    void stubReauth(MockUser user, {AuthProviderType provider = AuthProviderType.google}) {
      final mockProviderInfo = MockUserInfo();
      final mockCredential = MockUserCredential();
      when(() => user.reauthenticateWithCredential(any())).thenAnswer((_) async => mockCredential);

      switch (provider) {
        case AuthProviderType.google:
          when(() => mockProviderInfo.providerId).thenReturn('google.com');
          when(() => user.providerData).thenReturn([mockProviderInfo]);
          final account = MockGoogleSignInAccount();
          final authentication = MockGoogleSignInAuthentication();
          GoogleSignInStub.initialize(googleSignIn);
          when(() => googleSignIn.authenticate()).thenAnswer((_) async => account);
          when(() => account.authentication).thenReturn(authentication);
          when(() => authentication.idToken).thenReturn('google-id-token');
        case AuthProviderType.email:
          when(() => mockProviderInfo.providerId).thenReturn('password');
          when(() => user.providerData).thenReturn([mockProviderInfo]);
          when(() => user.email).thenReturn('test@example.com');
        case AuthProviderType.apple:
          when(() => mockProviderInfo.providerId).thenReturn('apple.com');
          when(() => user.providerData).thenReturn([mockProviderInfo]);
          final appleCredential = MockAuthorizationCredentialAppleID();
          when(() => appleCredential.identityToken).thenReturn('apple-token');
          when(
            () => appleSignInService.getCredential(
              scopes: any(named: 'scopes'),
              nonce: any(named: 'nonce'),
            ),
          ).thenAnswer((_) async => appleCredential);
        case AuthProviderType.facebook:
          when(() => mockProviderInfo.providerId).thenReturn('facebook.com');
          when(() => user.providerData).thenReturn([mockProviderInfo]);
      }
    }

    test('throws AuthenticationException when current user is null', () {
      // Arrange
      when(() => firebaseAuth.currentUser).thenReturn(null);

      // Act & Assert
      expect(datasource.deleteAccount, throwsA(isA<AuthenticationException>()));

      verify(() => firebaseAuth.currentUser).called(1);
      verifyNoMoreInteractions(firebaseAuth);
    });

    test('deletes firestore subcollections, parent document and firebase user successfully', () async {
      // Arrange
      final user = MockUser();
      final uid = TestData.userModel.id;

      when(() => firebaseAuth.currentUser).thenReturn(user);
      when(() => user.uid).thenReturn(uid);
      when(() => user.delete()).thenAnswer((_) async {});
      when(() => googleSignIn.signOut()).thenAnswer((_) async {});
      when(() => facebookAuth.logOut()).thenAnswer((_) async {});

      // Seed user profile document
      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid).set({'name': 'Soham'});

      // Seed followed tours subcollection
      await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(uid)
          .collection(FirebaseCollectionNames.followingToursCollection)
          .doc('101')
          .set({'id': 101});

      // Seed followed players subcollection
      await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(uid)
          .collection(FirebaseCollectionNames.followingPlayersCollection)
          .doc('201')
          .set({'id': 201});

      // Act
      await datasource.deleteAccount();

      // Assert — direct deletion without reauthentication when session is fresh
      verifyNever(() => user.reauthenticateWithCredential(any()));

      // Assert — parent document deleted
      final userSnapshot = await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid).get();
      expect(userSnapshot.exists, false);

      // Assert — followingTours subcollection deleted
      final toursSnapshot = await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(uid)
          .collection(FirebaseCollectionNames.followingToursCollection)
          .get();
      expect(toursSnapshot.docs, isEmpty);

      // Assert — followingPlayers subcollection deleted
      final playersSnapshot = await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(uid)
          .collection(FirebaseCollectionNames.followingPlayersCollection)
          .get();
      expect(playersSnapshot.docs, isEmpty);

      verify(() => firebaseAuth.currentUser).called(1);
      verify(() => user.delete()).called(1);
      verify(() => googleSignIn.signOut()).called(1);
      verify(() => facebookAuth.logOut()).called(1);
    });

    test('reauthenticates and deletes account when explicit provider credentials are provided', () async {
      // Arrange
      final user = MockUser();
      final uid = TestData.userModel.id;

      when(() => firebaseAuth.currentUser).thenReturn(user);
      when(() => user.uid).thenReturn(uid);
      when(() => user.delete()).thenAnswer((_) async {});
      when(() => googleSignIn.signOut()).thenAnswer((_) async {});
      when(() => facebookAuth.logOut()).thenAnswer((_) async {});
      stubReauth(user, provider: AuthProviderType.google);

      // Seed user profile document
      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid).set({'name': 'Soham'});

      // Act
      await datasource.deleteAccount(provider: AuthProviderType.google);

      // Assert — reauthentication called before deleting
      verify(() => user.reauthenticateWithCredential(any())).called(1);

      // Assert — parent document deleted
      final userSnapshot = await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid).get();
      expect(userSnapshot.exists, false);

      verify(() => user.delete()).called(1);
    });

    test('does NOT delete firestore data or firebase user when session is older than 5 minutes', () async {
      final user = MockUser();
      final metadata = MockUserMetadata();
      final uid = TestData.userModel.id;

      when(() => firebaseAuth.currentUser).thenReturn(user);
      when(() => user.uid).thenReturn(uid);
      when(() => user.metadata).thenReturn(metadata);
      when(() => metadata.lastSignInTime).thenReturn(DateTime.now().subtract(const Duration(minutes: 10)));

      // Seed data
      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid).set({'name': 'Soham'});

      await expectLater(datasource.deleteAccount, throwsA(isA<SessionExpiredException>()));

      final userSnapshot = await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid).get();
      expect(userSnapshot.exists, true);
      verifyNever(() => user.delete());
    });

    test('does NOT delete firestore data or firebase user when reauthentication fails (e.g. wrong password)', () async {
      final user = MockUser();
      final uid = TestData.userModel.id;
      final mockProviderInfo = MockUserInfo();
      when(() => mockProviderInfo.providerId).thenReturn('password');
      when(() => user.providerData).thenReturn([mockProviderInfo]);
      when(() => user.email).thenReturn('test@example.com');
      when(() => firebaseAuth.currentUser).thenReturn(user);
      when(() => user.uid).thenReturn(uid);
      when(
        () => user.reauthenticateWithCredential(any()),
      ).thenThrow(FirebaseAuthException(code: FirebaseAuthErrorCodes.wrongPassword));

      // Seed user profile and subcollections
      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid).set({'name': 'Soham'});
      await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(uid)
          .collection(FirebaseCollectionNames.followingToursCollection)
          .doc('101')
          .set({'id': 101});

      await expectLater(
        () => datasource.deleteAccount(provider: AuthProviderType.email, password: 'wrong-password'),
        throwsA(isA<InvalidCredentialException>()),
      );

      // Verify Firestore data is completely untouched
      final userSnapshot = await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid).get();
      expect(userSnapshot.exists, true);

      final toursSnapshot = await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(uid)
          .collection(FirebaseCollectionNames.followingToursCollection)
          .get();
      expect(toursSnapshot.docs.length, 1);

      verifyNever(() => user.delete());
    });

    test('does NOT delete firestore data or firebase user when user cancels reauthentication', () async {
      final user = MockUser();
      final uid = TestData.userModel.id;
      final mockProviderInfo = MockUserInfo();
      when(() => mockProviderInfo.providerId).thenReturn('google.com');
      when(() => user.providerData).thenReturn([mockProviderInfo]);
      when(() => firebaseAuth.currentUser).thenReturn(user);
      when(() => user.uid).thenReturn(uid);

      GoogleSignInStub.initialize(googleSignIn);
      when(
        () => googleSignIn.authenticate(),
      ).thenThrow(GoogleSignInException(code: GoogleSignInExceptionCode.canceled, description: 'User cancelled'));

      // Seed user profile and subcollections
      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid).set({'name': 'Soham'});

      await expectLater(
        () => datasource.deleteAccount(provider: AuthProviderType.google),
        throwsA(isA<UserCancelledException>()),
      );

      // Verify Firestore data is completely untouched
      final userSnapshot = await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid).get();
      expect(userSnapshot.exists, true);
      verifyNever(() => user.delete());
    });

    test('deletes subcollections even when parent document does not exist', () async {
      // Arrange
      final user = MockUser();
      final uid = TestData.userModel.id;

      when(() => firebaseAuth.currentUser).thenReturn(user);
      when(() => user.uid).thenReturn(uid);
      when(() => user.delete()).thenAnswer((_) async {});
      when(() => googleSignIn.signOut()).thenAnswer((_) async {});
      when(() => facebookAuth.logOut()).thenAnswer((_) async {});
      stubReauth(user);

      // Seed only the subcollection, no parent document
      await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(uid)
          .collection(FirebaseCollectionNames.followingToursCollection)
          .doc('101')
          .set({'id': 101});

      // Act — must not throw even though parent document does not exist
      await expectLater(datasource.deleteAccount(), completes);

      // Assert — subcollection deleted
      final toursSnapshot = await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(uid)
          .collection(FirebaseCollectionNames.followingToursCollection)
          .get();
      expect(toursSnapshot.docs, isEmpty);
      verify(() => user.delete()).called(1);
    });

    test('public documents are NOT deleted during account deletion', () async {
      // Arrange — seed public shared resources that must NOT be touched
      final user = MockUser();
      final uid = TestData.userModel.id;

      when(() => firebaseAuth.currentUser).thenReturn(user);
      when(() => user.uid).thenReturn(uid);
      when(() => user.delete()).thenAnswer((_) async {});
      when(() => googleSignIn.signOut()).thenAnswer((_) async {});
      when(() => facebookAuth.logOut()).thenAnswer((_) async {});
      stubReauth(user);

      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid).set({'name': 'Soham'});

      // Public tour image mapping document — must survive
      await firestore
          .collection(FirebaseCollectionNames.tourImageCollection)
          .doc(FirebaseCollectionNames.mappingDocument)
          .set({
            'images': {'1': 'path/to/image.png'},
          });

      // Public guide article — must survive
      await firestore.collection(FirebaseCollectionNames.guideCollection).doc('q1').set({
        'question': 'What is a drop shot?',
      });

      // Act
      await datasource.deleteAccount();

      // Assert — public data preserved
      final tourImageSnapshot = await firestore
          .collection(FirebaseCollectionNames.tourImageCollection)
          .doc(FirebaseCollectionNames.mappingDocument)
          .get();
      expect(tourImageSnapshot.exists, true);

      final guideSnapshot = await firestore.collection(FirebaseCollectionNames.guideCollection).doc('q1').get();
      expect(guideSnapshot.exists, true);
    });

    test('second user data is not affected when first user deletes account', () async {
      // Arrange
      final user1 = MockUser();
      const uid1 = 'user_1';
      const uid2 = 'user_2';

      when(() => firebaseAuth.currentUser).thenReturn(user1);
      when(() => user1.uid).thenReturn(uid1);
      when(() => user1.delete()).thenAnswer((_) async {});
      when(() => googleSignIn.signOut()).thenAnswer((_) async {});
      when(() => facebookAuth.logOut()).thenAnswer((_) async {});
      stubReauth(user1);

      // Seed user 1 data
      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid1).set({'name': 'User 1'});
      await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(uid1)
          .collection(FirebaseCollectionNames.followingToursCollection)
          .doc('10')
          .set({'id': 10});

      // Seed user 2 data
      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid2).set({'name': 'User 2'});
      await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(uid2)
          .collection(FirebaseCollectionNames.followingToursCollection)
          .doc('20')
          .set({'id': 20});

      // Act — delete user 1 account
      await datasource.deleteAccount();

      // Assert — user 1 data deleted
      final user1Snapshot = await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid1).get();
      expect(user1Snapshot.exists, false);

      final user1ToursSnapshot = await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(uid1)
          .collection(FirebaseCollectionNames.followingToursCollection)
          .get();
      expect(user1ToursSnapshot.docs, isEmpty);

      // Assert — user 2 data untouched
      final user2Snapshot = await firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid2).get();
      expect(user2Snapshot.exists, true);
      expect(user2Snapshot.data()?['name'], 'User 2');

      final user2ToursSnapshot = await firestore
          .collection(FirebaseCollectionNames.usersCollection)
          .doc(uid2)
          .collection(FirebaseCollectionNames.followingToursCollection)
          .get();
      expect(user2ToursSnapshot.docs.length, 1);
      expect(user2ToursSnapshot.docs.first.id, '20');
    });

    test('throws SessionExpiredException when firebase delete throws requires-recent-login', () async {
      // Arrange
      final user = MockUser();

      when(() => firebaseAuth.currentUser).thenReturn(user);
      when(() => user.uid).thenReturn(TestData.userModel.id);
      stubReauth(user);
      when(() => user.delete()).thenThrow(FirebaseAuthException(code: 'requires-recent-login'));

      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(TestData.userModel.id).set({
        'name': 'Soham',
      });

      // Act & Assert
      await expectLater(datasource.deleteAccount, throwsA(isA<SessionExpiredException>()));

      verify(() => firebaseAuth.currentUser).called(1);
      verify(() => user.delete()).called(1);
    });

    test('throws ServerException when unexpected exception occurs', () async {
      // Arrange
      final user = MockUser();

      when(() => firebaseAuth.currentUser).thenReturn(user);
      when(() => user.uid).thenReturn(TestData.userModel.id);
      stubReauth(user);
      when(() => user.delete()).thenThrow(Exception('Unexpected'));

      await firestore.collection(FirebaseCollectionNames.usersCollection).doc(TestData.userModel.id).set({
        'name': 'Soham',
      });

      // Act & Assert
      await expectLater(datasource.deleteAccount, throwsA(isA<ServerException>()));

      verify(() => firebaseAuth.currentUser).called(1);
      verify(() => user.delete()).called(1);
    });
  });

  group('getLinkedProviders', () {
    test('returns empty list when current user is null', () {
      when(() => firebaseAuth.currentUser).thenReturn(null);
      expect(datasource.getLinkedProviders(), isEmpty);
    });

    test('returns linked providers correctly from user.providerData', () {
      final user = MockUser();
      final p1 = MockUserInfo();
      final p2 = MockUserInfo();
      when(() => p1.providerId).thenReturn('google.com');
      when(() => p2.providerId).thenReturn('password');
      when(() => user.providerData).thenReturn([p1, p2]);
      when(() => firebaseAuth.currentUser).thenReturn(user);

      final providers = datasource.getLinkedProviders();
      expect(providers, [AuthProviderType.google, AuthProviderType.email]);
    });

    test('defaults to google when providerData has no matching supported providers', () {
      final user = MockUser();
      when(() => user.providerData).thenReturn([]);
      when(() => firebaseAuth.currentUser).thenReturn(user);

      final providers = datasource.getLinkedProviders();
      expect(providers, [AuthProviderType.google]);
    });
  });
}
