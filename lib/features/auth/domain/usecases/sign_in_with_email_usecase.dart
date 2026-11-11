import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';
import 'package:drop_volley/features/auth/domain/repositories/auth_repository.dart';

class SignInWithEmailUsecase {
  const SignInWithEmailUsecase(this._repository);

  final AuthRepository _repository;

  Future<Result<UserEntity, Failure>> call({required String email, required String password}) {
    return _repository.signInWithEmailAndPassword(email: email, password: password);
  }
}
