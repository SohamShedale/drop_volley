import 'package:drop_volley/features/auth/domain/entities/auth_user.dart';
import 'package:drop_volley/features/auth/domain/repositories/auth_repository.dart';

final class AuthStateChangesUsecase {
  const AuthStateChangesUsecase(this._repository);

  final AuthRepository _repository;

  Stream<AuthUser?> call() {
    return _repository.authStateChanges();
  }
}
