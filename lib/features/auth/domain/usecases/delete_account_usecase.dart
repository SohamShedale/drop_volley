import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/auth/domain/repositories/auth_repository.dart';

class DeleteAccountUsecase {
  const DeleteAccountUsecase(this._repository);

  final AuthRepository _repository;

  Future<Result<void, Failure>> call({AuthProviderType? provider, String? password}) {
    return _repository.deleteAccount(provider: provider, password: password);
  }

  List<AuthProviderType> getLinkedProviders() {
    return _repository.getLinkedProviders();
  }
}
