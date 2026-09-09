import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/entities/auth_user.dart';

abstract interface class AuthRepository {
  Future<Result<AuthUser, Failure>> signIn(AuthProvider provider);

  Stream<AuthUser?> authStateChanges();

  Future<Result<AuthUser?, Failure>> getCurrentUser();

  Future<Result<void, Failure>> signOut();
}
