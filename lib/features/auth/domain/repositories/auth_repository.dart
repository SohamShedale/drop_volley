import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';

abstract interface class AuthRepository {
  Future<Result<UserEntity, Failure>> signIn(AuthProviderType provider);

  Future<Result<UserEntity, Failure>> signInWithEmailAndPassword({required String email, required String password});

  Stream<UserEntity?> authStateChanges();

  Future<Result<void, Failure>> signOut();

  List<AuthProviderType> getLinkedProviders();

  Future<Result<void, Failure>> deleteAccount({AuthProviderType? provider, String? password});
}
