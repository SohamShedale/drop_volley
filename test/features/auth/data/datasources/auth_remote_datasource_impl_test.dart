import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/firebase/firebase_collection_names.dart';
import 'package:drop_volley/features/auth/data/datasources/auth_remote_datasource_impl.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/test_data.dart';
import '../../../../mocks/firebase/mock_facebook_auth.dart';
import '../../../../mocks/firebase/mock_firebase.dart';
import '../../../../mocks/firebase/mock_firebase_auth.dart';
import '../../../../mocks/firebase/mock_google_sign_in.dart';
import '../../../../mocks/mock_logger.dart';

void main() {
  late MockFirebaseAuth firebaseAuth;
  late MockGoogleSignIn googleSignIn;
  late MockFacebookAuth facebookAuth;
  late FakeFirebaseFirestore firestore;
  late MockLogger logger;

  late AuthRemoteDatasourceImpl datasource;

  setUp(() {
    firebaseAuth = MockFirebaseAuth();
    googleSignIn = MockGoogleSignIn();
    facebookAuth = MockFacebookAuth();
    firestore = FakeFirebaseFirestore();
    logger = MockLogger();

    datasource = AuthRemoteDatasourceImpl(firebaseAuth, googleSignIn, facebookAuth, firestore, logger);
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
