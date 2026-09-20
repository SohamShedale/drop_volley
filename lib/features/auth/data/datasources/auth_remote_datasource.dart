import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/features/auth/data/models/user_model.dart';

abstract interface class AuthRemoteDatasource {
  Future<UserModel> signIn(AuthProviderType provider);

  Stream<UserModel?> authStateChanges();

  Future<void> signOut();

  Future<void> deleteAccount();
}
