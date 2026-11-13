import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/features/auth/data/models/user_model.dart';

abstract interface class AuthRemoteDatasource {
  Future<UserModel> signIn(AuthProviderType provider);

  Future<UserModel> signInWithEmailAndPassword({required String email, required String password});

  Stream<UserModel?> authStateChanges();

  Future<void> signOut();

  List<AuthProviderType> getLinkedProviders();

  Future<void> deleteAccount({AuthProviderType? provider, String? password});
}
