import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/repositories/auth_repository.dart';

final class DeleteAccountUsecase {
  const DeleteAccountUsecase(this._repository);

  final AuthRepository _repository;

  Future<Result<void, Failure>> call() {
    return _repository.deleteAccount();
  }
}
