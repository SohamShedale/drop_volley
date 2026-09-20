import 'dart:convert';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/firebase/firebase_auth_error_mapper.dart';
import 'package:drop_volley/core/firebase/firebase_collection_names.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:drop_volley/features/auth/data/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  AuthRemoteDatasourceImpl(this._firebaseAuth, this._googleSignIn, this._facebookAuth, this._firestore, this._logger);

  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  final FacebookAuth _facebookAuth;
  final FirebaseFirestore _firestore;
  final AppLogger _logger;

  @override
  Future<UserModel> signIn(AuthProviderType provider) async {
    switch (provider) {
      case AuthProviderType.google:
        return _signInWithGoogle();
      case AuthProviderType.apple:
        return _signInWithApple();
      case AuthProviderType.facebook:
        return _signInWithFacebook();
    }
  }

  @override
  Stream<UserModel?> authStateChanges() {
    return _firebaseAuth.authStateChanges().map((user) => user == null ? null : UserModel.fromFirebaseUser(user));
  }

  @override
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _facebookAuth.logOut();
    await _firebaseAuth.signOut();
  }

  @override
  Future<void> deleteAccount() async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      _logger.error('Firebase returned null user');
      throw const AuthenticationException();
    }

    final uid = user.uid;

    try {
      await _firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid).delete();
      await user.delete();
    } on FirebaseAuthException catch (e, stackTrace) {
      _logger.error('${e.message}', stackTrace: stackTrace);
      throw mapFirebaseAuthException(e);
    } catch (e, stackTrace) {
      _logger.error('Unexpected error: $e', stackTrace: stackTrace);
      throw const ServerException();
    }
  }

  /// Helper to generate a cryptographically secure random nonce string
  String _generateNonce([int length = 32]) {
    const charset = '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(length, (_) => charset[random.nextInt(charset.length)]).join();
  }

  /// Helper to compute the SHA-256 hash of a raw string
  String _sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<void> _saveOrUpdateUserInFirestore(UserModel user, {required bool isNewUser}) async {
    try {
      final userDocRef = _firestore.collection(FirebaseCollectionNames.usersCollection).doc(user.id);

      await userDocRef.set(user.toFirestore(isNewUser: isNewUser), SetOptions(merge: true));

      _logger.info('Firestore user profile synced for UID: ${user.id}');
    } catch (e, stackTrace) {
      _logger.error('Failed to sync user to firestore: $e', stackTrace: stackTrace);
      throw const ServerException();
    }
  }

  Future<UserModel> _signInWithGoogle() async {
    try {
      await _googleSignIn.initialize(
        serverClientId: '411310324092-cmuupjd0jtcgf926f1jh2ijdja6q6h0n.apps.googleusercontent.com',
      );

      final GoogleSignInAccount account = await _googleSignIn.authenticate();

      final GoogleSignInAuthentication auth = account.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(idToken: auth.idToken);

      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);

      final User? firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        _logger.error('Firebase returned null user');
        throw const ServerException();
      }

      final userModel = UserModel.fromFirebaseUser(firebaseUser);
      final isNewUser = userCredential.additionalUserInfo?.isNewUser ?? false;

      await _saveOrUpdateUserInFirestore(userModel, isNewUser: isNewUser);

      _logger.info('Sign-in with google successful. User: ${userModel.id}');

      return userModel;
    } on GoogleSignInException catch (_, stackTrace) {
      _logger.error('User cancelled sign-in', stackTrace: stackTrace);
      throw const UserCancelledException();
    } on FirebaseAuthException catch (e, stackTrace) {
      _logger.error('${e.message}', stackTrace: stackTrace);
      throw mapFirebaseAuthException(e);
    } catch (e, stackTrace) {
      _logger.error('Unexpected error: $e', stackTrace: stackTrace);
      throw const ServerException();
    }
  }

  Future<UserModel> _signInWithApple() async {
    try {
      final rawNonce = _generateNonce();
      final hashedNonce = _sha256ofString(rawNonce);

      final AuthorizationCredentialAppleID appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName],
        nonce: hashedNonce,
      );

      final OAuthCredential credential = OAuthProvider(
        'apple.com',
      ).credential(idToken: appleCredential.identityToken, rawNonce: rawNonce);

      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);

      final User? firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        _logger.error('Firebase returned null user');
        throw const ServerException();
      }

      if (appleCredential.givenName != null &&
          (firebaseUser.displayName == null || firebaseUser.displayName!.isEmpty)) {
        final fullName = '${appleCredential.givenName ?? ''} ${appleCredential.familyName ?? ''}'.trim();

        if (fullName.isNotEmpty) {
          await firebaseUser.updateDisplayName(fullName);
          await firebaseUser.reload();
        }
      }

      final updatedUser = _firebaseAuth.currentUser ?? firebaseUser;
      final userModel = UserModel.fromFirebaseUser(updatedUser);
      final isNewUser = userCredential.additionalUserInfo?.isNewUser ?? false;

      await _saveOrUpdateUserInFirestore(userModel, isNewUser: isNewUser);

      _logger.info('Sign-in with apple successful. User: ${firebaseUser.uid}');

      return userModel;
    } on SignInWithAppleException catch (_, stackTrace) {
      _logger.error('User cancelled sign-in', stackTrace: stackTrace);
      throw const UserCancelledException();
    } on FirebaseAuthException catch (e, stackTrace) {
      _logger.error('${e.message}', stackTrace: stackTrace);
      throw mapFirebaseAuthException(e);
    } catch (e, stackTrace) {
      _logger.error('Unexpected error: $e', stackTrace: stackTrace);
      throw const ServerException();
    }
  }

  Future<UserModel> _signInWithFacebook() async {
    try {
      final LoginResult loginResult = await _facebookAuth.login();

      if (loginResult.status == LoginStatus.cancelled) {
        throw const UserCancelledException();
      }

      if (loginResult.status == LoginStatus.failed) {
        throw const ServerException();
      }

      final AccessToken? accessToken = loginResult.accessToken;
      if (accessToken == null) {
        _logger.error('Facebook returned null access token');
        throw const ServerException();
      }

      final OAuthCredential credential = FacebookAuthProvider.credential(accessToken.tokenString);

      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);

      final User? firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        _logger.error('Firebase returned null user');
        throw const ServerException();
      }

      final userModel = UserModel.fromFirebaseUser(firebaseUser);
      final isNewUser = userCredential.additionalUserInfo?.isNewUser ?? false;

      await _saveOrUpdateUserInFirestore(userModel, isNewUser: isNewUser);

      _logger.info('Sign-in with facebook successful. User: ${firebaseUser.uid}');
      return userModel;
    } on FirebaseAuthException catch (e, stackTrace) {
      _logger.error('${e.message}', stackTrace: stackTrace);
      throw mapFirebaseAuthException(e);
    } catch (e, stackTrace) {
      _logger.error('Unexpected error: $e', stackTrace: stackTrace);
      throw const ServerException();
    }
  }
}
