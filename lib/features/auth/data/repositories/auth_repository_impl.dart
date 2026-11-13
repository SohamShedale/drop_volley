import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/core/network/safe_call.dart';
import 'package:drop_volley/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';
import 'package:drop_volley/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remoteDatasource);

  final AuthRemoteDatasource _remoteDatasource;

  @override
  Future<Result<UserEntity, Failure>> signIn(AuthProviderType provider) {
    return safeCall(() async {
      final userModel = await _remoteDatasource.signIn(provider);
      return userModel.toEntity();
    });
  }

  @override
  Future<Result<UserEntity, Failure>> signInWithEmailAndPassword({required String email, required String password}) {
    return safeCall(() async {
      final userModel = await _remoteDatasource.signInWithEmailAndPassword(email: email, password: password);
      return userModel.toEntity();
    });
  }

  @override
  Stream<UserEntity?> authStateChanges() {
    return _remoteDatasource.authStateChanges().map((userModel) => userModel?.toEntity());
  }

  @override
  Future<Result<void, Failure>> signOut() {
    return safeCall(() async {
      await _remoteDatasource.signOut();
    });
  }

  @override
  List<AuthProviderType> getLinkedProviders() {
    return _remoteDatasource.getLinkedProviders();
  }

  @override
  Future<Result<void, Failure>> deleteAccount({AuthProviderType? provider, String? password}) {
    return safeCall(() async {
      await _remoteDatasource.deleteAccount(provider: provider, password: password);
    });
  }
}
