import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/firebase/firebase_auth_error_mapper.dart';
import 'package:drop_volley/core/firebase/firebase_collection_names.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/utils/apple_auth_utils.dart';
import 'package:drop_volley/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:drop_volley/features/auth/data/models/user_model.dart';
import 'package:drop_volley/features/auth/data/services/apple_sign_in_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  AuthRemoteDatasourceImpl(
    this._firebaseAuth,
    this._googleSignIn,
    this._facebookAuth,
    this._appleSignInService,
    this._firestore,
    this._logger,
  );

  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  final FacebookAuth _facebookAuth;
  final AppleSignInService _appleSignInService;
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
      _logger.error(e.message ?? e.code, stackTrace: stackTrace);
      throw mapFirebaseAuthException(e);
    } catch (e, stackTrace) {
      _logger.error('Unexpected error: $e', stackTrace: stackTrace);
      throw const ServerException();
    }
  }

  Future<void> _saveOrUpdateUserInFirestore(UserModel user, {required bool isNewUser}) async {
    final userDocRef = _firestore.collection(FirebaseCollectionNames.usersCollection).doc(user.id);

    await userDocRef.set(user.toFirestore(isNewUser: isNewUser), SetOptions(merge: true));

    _logger.info('Firestore user profile synced for UID: ${user.id}');
  }

  Future<UserModel> _finalizeSignIn(UserCredential userCredential, {User? firebaseUser}) async {
    final user = firebaseUser ?? userCredential.user;

    if (user == null) {
      _logger.error('Firebase returned null user');
      throw const ServerException();
    }

    final userModel = UserModel.fromFirebaseUser(user);

    final isNewUser = userCredential.additionalUserInfo?.isNewUser ?? false;

    await _saveOrUpdateUserInFirestore(userModel, isNewUser: isNewUser);

    return userModel;
  }

  Never _handleSignInException(Object error, StackTrace stackTrace) {
    switch (error) {
      case UserCancelledException():
        Error.throwWithStackTrace(error, stackTrace);

      case FirebaseAuthException():
        _logger.error(error.message ?? error.code, stackTrace: stackTrace);
        throw mapFirebaseAuthException(error);

      default:
        _logger.error('Unexpected error: $error', stackTrace: stackTrace);
        throw const ServerException();
    }
  }

  Future<UserModel> _signInWithGoogle() async {
    try {
      await _googleSignIn.initialize(serverClientId: AppConstants.googleServerClientId);

      final GoogleSignInAccount account = await _googleSignIn.authenticate();

      final GoogleSignInAuthentication auth = account.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(idToken: auth.idToken);

      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);

      final userModel = await _finalizeSignIn(userCredential);

      _logger.info('Sign-in with google successful. User: ${userModel.id}');

      return userModel;
    } on GoogleSignInException catch (_, stackTrace) {
      _logger.error('User cancelled sign-in', stackTrace: stackTrace);
      throw const UserCancelledException();
    } catch (e, stackTrace) {
      _handleSignInException(e, stackTrace);
    }
  }

  Future<UserModel> _signInWithApple() async {
    try {
      final rawNonce = generateNonceForApple();
      final hashedNonce = sha256ofString(rawNonce);

      final appleCredential = await _appleSignInService.getCredential(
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
      final userModel = await _finalizeSignIn(userCredential, firebaseUser: updatedUser);

      _logger.info('Sign-in with apple successful. User: ${userModel.id}');

      return userModel;
    } on SignInWithAppleException catch (_, stackTrace) {
      _logger.error('User cancelled sign-in', stackTrace: stackTrace);
      throw const UserCancelledException();
    } catch (e, stackTrace) {
      _handleSignInException(e, stackTrace);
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

      final userModel = await _finalizeSignIn(userCredential);

      _logger.info('Sign-in with facebook successful. User: ${userModel.id}');

      return userModel;
    } catch (e, stackTrace) {
      _handleSignInException(e, stackTrace);
    }
  }
}
