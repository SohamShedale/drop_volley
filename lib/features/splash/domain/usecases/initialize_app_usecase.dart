import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/features/splash/domain/repositories/startup_repository.dart';

class InitializeAppUsecase {
  const InitializeAppUsecase(this._repository);

  final StartupRepository _repository;

  Future<StartupDestination> call() {
    return _repository.initialize();
  }
}
