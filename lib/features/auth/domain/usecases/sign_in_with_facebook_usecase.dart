import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';
import 'package:drop_volley/features/auth/domain/repositories/auth_repository.dart';

final class SignInWithFacebookUsecase {
  const SignInWithFacebookUsecase(this._repository);

  final AuthRepository _repository;

  Future<Result<UserEntity, Failure>> call() {
    return _repository.signIn(AuthProvider.facebook);
  }
}
