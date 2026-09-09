import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';

abstract interface class AuthRepository {
  Future<Result<UserEntity, Failure>> signIn(AuthProvider provider);

  Stream<UserEntity?> authStateChanges();

  Future<Result<UserEntity?, Failure>> getCurrentUser();

  Future<Result<void, Failure>> signOut();
}
