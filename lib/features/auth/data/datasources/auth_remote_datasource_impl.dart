import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/firebase/firebase_auth_error_mapper.dart';
import 'package:drop_volley/core/firebase/firebase_collection_names.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/utils/auth_utils.dart';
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
  AuthCredential? _pendingLinkCredential;
  String? _pendingLinkEmail;

  @override
  Future<UserModel> signIn(AuthProviderType provider) async {
    try {
      final user = switch (provider) {
        AuthProviderType.google => await _signInWithGoogle(),
        AuthProviderType.apple => await _signInWithApple(),
        AuthProviderType.facebook => await _signInWithFacebook(),
        AuthProviderType.email => throw UnsupportedError(
          'Email provider requires email and password. Use signInWithEmailAndPassword instead.',
        ),
      };

      return user;
    } on FirebaseAuthException catch (error, stackTrace) {
      if (error.code == 'account-exists-with-different-credential' && error.credential != null) {
        _pendingLinkCredential = error.credential;
        _pendingLinkEmail = error.email;

        throw AccountLinkRequiredException(email: error.email);
      }

      _handleSignInException(error, stackTrace);
    }
  }

  @override
  Future<UserModel> signInWithEmailAndPassword({required String email, required String password}) async {
    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(email: email.trim(), password: password);

      final user = userCredential.user;
      if (user == null) {
        throw const ServerException();
      }

      final userDocRef = _firestore.collection(FirebaseCollectionNames.usersCollection).doc(user.uid);
      final docSnapshot = await userDocRef.get();

      if (!docSnapshot.exists) {
        _logger.error('Reviewer user ${user.uid} does not exist in Firestore. Aborting sign in.');
        await _firebaseAuth.signOut();
        throw const AuthenticationException();
      }

      final now = DateTime.now().millisecondsSinceEpoch;
      await userDocRef.update({'lastLoginAtMillis': now, 'updatedAtMillis': now});

      final userModel = UserModel.fromFirestore(docSnapshot.data()!, user.uid);
      _logger.info('Sign-in with email successful for existing reviewer: ${userModel.id}');
      return userModel;
    } on FirebaseAuthException catch (error, stackTrace) {
      _logger.error(error.message ?? error.code, stackTrace: stackTrace);
      throw mapFirebaseAuthException(error);
    } catch (e, stackTrace) {
      if (e is AppException) rethrow;
      _logger.error('Unexpected error during email sign in: $e', stackTrace: stackTrace);
      throw const ServerException();
    }
  }

  @override
  Stream<UserModel?> authStateChanges() {
    return _firebaseAuth.authStateChanges().map((user) => user == null ? null : UserModel.fromFirebaseUser(user));
  }

  @override
  Future<void> signOut() async {
    _pendingLinkCredential = null;
    _pendingLinkEmail = null;
    await _signOutProviders();
    await _firebaseAuth.signOut();
  }

  Future<void> _signOutProviders() async {
    try {
      await _googleSignIn.signOut();
    } catch (e, stackTrace) {
      _logger.warning('Google provider sign-out failed', error: e, stackTrace: stackTrace);
    }

    try {
      await _facebookAuth.logOut();
    } catch (e, stackTrace) {
      _logger.warning('Facebook provider sign-out failed', error: e, stackTrace: stackTrace);
    }
  }

  @override
  List<AuthProviderType> getLinkedProviders() {
    final user = _firebaseAuth.currentUser;
    if (user == null) return const [];

    final providers = <AuthProviderType>[];
    List<UserInfo> providerData = const [];
    try {
      providerData = user.providerData;
    } catch (_) {}

    for (final info in providerData) {
      final type = switch (info.providerId) {
        'google.com' => AuthProviderType.google,
        'apple.com' => AuthProviderType.apple,
        'facebook.com' => AuthProviderType.facebook,
        'password' => AuthProviderType.email,
        _ => null,
      };
      if (type != null && !providers.contains(type)) {
        providers.add(type);
      }
    }

    if (providers.isEmpty) {
      providers.add(AuthProviderType.google);
    }

    return providers;
  }

  @override
  Future<void> deleteAccount({AuthProviderType? provider, String? password}) async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      _logger.error('Firebase returned null user');
      throw const AuthenticationException();
    }

    final uid = user.uid;

    // 1. If explicit credentials are provided (e.g. after a session-expired challenge),
    // reauthenticate with the target provider before performing any destructive operation.
    if (provider != null || password != null) {
      final linkedProviders = getLinkedProviders();
      final targetProvider = provider ?? (linkedProviders.isNotEmpty ? linkedProviders.first : AuthProviderType.google);

      try {
        await _reauthenticate(user, targetProvider, password: password);
      } on FirebaseAuthException catch (e, stackTrace) {
        _logger.error('Reauthentication failed with FirebaseAuthException: ${e.code}', stackTrace: stackTrace);
        throw mapFirebaseAuthException(e);
      } on AppException {
        rethrow;
      } catch (e, stackTrace) {
        _logger.error('Unexpected error during reauthentication: $e', stackTrace: stackTrace);
        throw const ServerException();
      }
    } else {
      // Direct deletion: if user's session is older than 5 minutes, abort upfront
      // to prevent deleting Firestore data when Firebase Auth would reject user.delete().
      DateTime? lastSignIn;
      try {
        lastSignIn = user.metadata.lastSignInTime;
      } catch (_) {}

      if (lastSignIn != null && DateTime.now().difference(lastSignIn) > const Duration(minutes: 5)) {
        _logger.warning('User last sign-in was more than 5 minutes ago. Requires reauthentication.');
        throw const SessionExpiredException();
      }
    }

    // 2. Delete user-owned Firestore data, then delete the Firebase Auth account.
    try {
      // Delete user-owned subcollections first (Firestore does not cascade-delete
      // subcollections when the parent document is deleted).
      await _deleteSubcollection(uid: uid, subcollection: FirebaseCollectionNames.followingToursCollection);
      await _deleteSubcollection(uid: uid, subcollection: FirebaseCollectionNames.followingPlayersCollection);

      // Delete the parent user document.
      await _firestore.collection(FirebaseCollectionNames.usersCollection).doc(uid).delete();

      // Delete the Firebase Authentication account.
      await user.delete();
      await _signOutProviders();

      _logger.info('Account and known user-owned Firestore data deleted');
    } on FirebaseAuthException catch (e, stackTrace) {
      _logger.error(e.message ?? e.code, stackTrace: stackTrace);
      throw mapFirebaseAuthException(e);
    } catch (e, stackTrace) {
      _logger.error('Unexpected error during account deletion: $e', stackTrace: stackTrace);
      throw const ServerException();
    }
  }

  Future<void> _reauthenticate(User user, AuthProviderType provider, {String? password}) async {
    final credential = await _getFreshCredential(user, provider, password: password);
    await user.reauthenticateWithCredential(credential);
    _logger.info('User ${user.uid} reauthenticated successfully with provider: ${provider.name}');
  }

  Future<AuthCredential> _getFreshCredential(User user, AuthProviderType provider, {String? password}) async {
    switch (provider) {
      case AuthProviderType.google:
        try {
          await _googleSignIn.initialize();
          final GoogleSignInAccount account = await _googleSignIn.authenticate();
          final GoogleSignInAuthentication auth = account.authentication;
          return GoogleAuthProvider.credential(idToken: auth.idToken);
        } on GoogleSignInException catch (e, stackTrace) {
          _logger.error(
            'User cancelled Google reauthentication, code=${e.code} description=${e.description} details=${e.details}',
            stackTrace: stackTrace,
          );
          throw const UserCancelledException();
        } catch (e, stackTrace) {
          if (e is AppException) rethrow;
          _handleSignInException(e, stackTrace);
        }

      case AuthProviderType.apple:
        try {
          final rawNonce = generateNoncee();
          final hashedNonce = sha256ofString(rawNonce);

          final appleCredential = await _appleSignInService.getCredential(
            scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName],
            nonce: hashedNonce,
          );

          return OAuthProvider('apple.com').credential(idToken: appleCredential.identityToken, rawNonce: rawNonce);
        } on SignInWithAppleException catch (_, stackTrace) {
          _logger.error('User cancelled Apple reauthentication', stackTrace: stackTrace);
          throw const UserCancelledException();
        } catch (e, stackTrace) {
          if (e is AppException) rethrow;
          _handleSignInException(e, stackTrace);
        }

      case AuthProviderType.facebook:
        try {
          if (Platform.isIOS) {
            final rawNonce = generateNoncee();
            final hashedNonce = sha256ofString(rawNonce);

            final LoginResult loginResult = await _facebookAuth.login(
              permissions: ['public_profile', 'email'],
              loginTracking: LoginTracking.limited,
              nonce: hashedNonce,
            );

            if (loginResult.status == LoginStatus.cancelled) {
              throw const UserCancelledException();
            }

            if (loginResult.status != LoginStatus.success) {
              _logger.error('Facebook Limited Login failed during reauthentication: ${loginResult.message}');
              throw const ServerException();
            }

            final AccessToken? accessToken = loginResult.accessToken;
            if (accessToken == null || accessToken is! LimitedToken) {
              _logger.error('Facebook did not return a valid Limited Login token');
              throw const ServerException();
            }

            return OAuthProvider('facebook.com').credential(idToken: accessToken.tokenString, rawNonce: rawNonce);
          } else {
            final LoginResult loginResult = await _facebookAuth.login(permissions: ['public_profile', 'email']);

            if (loginResult.status == LoginStatus.cancelled) {
              throw const UserCancelledException();
            }

            if (loginResult.status != LoginStatus.success) {
              _logger.error('Facebook login failed during reauthentication: ${loginResult.message}');
              throw const ServerException();
            }

            final AccessToken? accessToken = loginResult.accessToken;
            if (accessToken == null) {
              _logger.error('Facebook returned null access token');
              throw const ServerException();
            }

            return FacebookAuthProvider.credential(accessToken.tokenString);
          }
        } on AppException {
          rethrow;
        } catch (e, stackTrace) {
          _handleSignInException(e, stackTrace);
        }

      case AuthProviderType.email:
        final email = user.email;
        if (email == null || email.isEmpty || password == null || password.isEmpty) {
          throw const InvalidCredentialException(message: 'Password is required for email reauthentication.');
        }
        return EmailAuthProvider.credential(email: email, password: password);
    }
  }

  /// Deletes all documents in [subcollection] under `users/{uid}` using
  /// paginated batched writes to handle an arbitrary number of documents safely.
  Future<void> _deleteSubcollection({required String uid, required String subcollection}) async {
    const int batchSize = 100;

    final collectionRef = _firestore
        .collection(FirebaseCollectionNames.usersCollection)
        .doc(uid)
        .collection(subcollection);

    while (true) {
      final snapshot = await collectionRef.limit(batchSize).get();

      if (snapshot.docs.isEmpty) break;

      final batch = _firestore.batch();
      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();

      _logger.info('Deleted ${snapshot.docs.length} docs from $subcollection for UID: $uid');

      // If fewer documents than the batch size were returned, we have reached
      // the end of the collection.
      if (snapshot.docs.length < batchSize) break;
    }
  }

  Future<void> _saveOrUpdateUserInFirestore(UserModel user, {required bool isNewUser}) async {
    final userDocRef = _firestore.collection(FirebaseCollectionNames.usersCollection).doc(user.id);

    await userDocRef.set(user.toFirestore(isNewUser: isNewUser), SetOptions(merge: true));

    _logger.info('Firestore user profile synced for UID: ${user.id}');
  }

  Future<UserModel> _finalizeSignIn(UserCredential userCredential) async {
    var credentialToFinalize = userCredential;

    final pendingCredential = _pendingLinkCredential;
    final pendingEmail = _pendingLinkEmail;
    final signedInUser = userCredential.user;

    if (pendingCredential != null && signedInUser != null) {
      final signedInEmail = signedInUser.email;

      // Avoid linking the pending credential to a different email account.
      if (pendingEmail != null && signedInEmail != null && pendingEmail.toLowerCase() != signedInEmail.toLowerCase()) {
        throw AccountLinkRequiredException(email: pendingEmail);
      }

      final linkedCredential = await signedInUser.linkWithCredential(pendingCredential);

      credentialToFinalize = linkedCredential;

      // Clear only after linking succeeds.
      _pendingLinkCredential = null;
      _pendingLinkEmail = null;
    }

    final user = credentialToFinalize.user;
    if (user == null) {
      throw const ServerException();
    }

    final userModel = UserModel.fromFirebaseUser(user);

    await _saveOrUpdateUserInFirestore(
      userModel,
      isNewUser: credentialToFinalize.additionalUserInfo?.isNewUser ?? false,
    );

    return userModel;
  }

  Never _handleSignInException(Object error, StackTrace stackTrace) {
    switch (error) {
      case UserCancelledException():
        Error.throwWithStackTrace(error, stackTrace);

      case FirebaseAuthException():
        if (error.code == 'account-exists-with-different-credential' && error.credential != null) {
          _pendingLinkCredential = error.credential;
          _pendingLinkEmail = error.email;
          throw AccountLinkRequiredException(email: error.email);
        }
        _logger.error(error.message ?? error.code, stackTrace: stackTrace);
        throw mapFirebaseAuthException(error);

      default:
        _logger.error('Unexpected error: $error', stackTrace: stackTrace);
        throw const ServerException();
    }
  }

  Future<UserModel> _signInWithGoogle() async {
    try {
      await _googleSignIn.initialize();

      final GoogleSignInAccount account = await _googleSignIn.authenticate();

      final GoogleSignInAuthentication auth = account.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(idToken: auth.idToken);

      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);

      final userModel = await _finalizeSignIn(userCredential);

      _logger.info('Sign-in with google successful. User: ${userModel.id}');

      return userModel;
    } on GoogleSignInException catch (e, stackTrace) {
      _logger.error(
        'User cancelled sign-in, code=${e.code} description=${e.description} details=${e.details}',
        stackTrace: stackTrace,
      );
      throw const UserCancelledException();
    } catch (e, stackTrace) {
      _handleSignInException(e, stackTrace);
    }
  }

  Future<UserModel> _signInWithApple() async {
    try {
      final rawNonce = generateNoncee();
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

      // final updatedUser = _firebaseAuth.currentUser ?? firebaseUser;
      final userModel = await _finalizeSignIn(userCredential);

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
      late final OAuthCredential credential;

      if (Platform.isIOS) {
        // Generate raw nonce and its SHA-256 hash.
        final rawNonce = generateNoncee();
        final hashedNonce = sha256ofString(rawNonce);

        // Facebook Limited Login.
        final LoginResult loginResult = await _facebookAuth.login(
          permissions: ['public_profile', 'email'],
          loginTracking: LoginTracking.limited,
          nonce: hashedNonce,
        );

        if (loginResult.status == LoginStatus.cancelled) {
          throw const UserCancelledException();
        }

        if (loginResult.status != LoginStatus.success) {
          _logger.error('Facebook Limited Login failed: ${loginResult.message}');
          throw const ServerException();
        }

        final AccessToken? accessToken = loginResult.accessToken;

        if (accessToken == null || accessToken is! LimitedToken) {
          _logger.error('Facebook did not return a valid Limited Login token');
          throw const ServerException();
        }

        credential = OAuthProvider('facebook.com').credential(idToken: accessToken.tokenString, rawNonce: rawNonce);
      } else {
        // Android: Classic Facebook Login.
        final LoginResult loginResult = await _facebookAuth.login(permissions: ['public_profile', 'email']);

        if (loginResult.status == LoginStatus.cancelled) {
          throw const UserCancelledException();
        }

        if (loginResult.status != LoginStatus.success) {
          _logger.error('Facebook login failed: ${loginResult.message}');
          throw const ServerException();
        }

        final AccessToken? accessToken = loginResult.accessToken;

        if (accessToken == null) {
          _logger.error('Facebook returned null access token');
          throw const ServerException();
        }

        credential = FacebookAuthProvider.credential(accessToken.tokenString);
      }

      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);

      final UserModel userModel = await _finalizeSignIn(userCredential);

      _logger.info('Sign-in with Facebook successful. User: ${userModel.id}');

      return userModel;
    } catch (e, stackTrace) {
      _handleSignInException(e, stackTrace);
    }
  }
}
