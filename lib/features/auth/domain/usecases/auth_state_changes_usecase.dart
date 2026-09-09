import 'package:drop_volley/features/auth/domain/entities/user_entity.dart';
import 'package:drop_volley/features/auth/domain/repositories/auth_repository.dart';

final class AuthStateChangesUsecase {
  const AuthStateChangesUsecase(this._repository);

  final AuthRepository _repository;

  Stream<UserEntity?> call() {
    return _repository.authStateChanges();
  }
}
