import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/features/splash/data/datasources/startup_local_datasource.dart';
import 'package:drop_volley/features/splash/domain/repositories/startup_repository.dart';

class StartupRepositoryImpl implements StartupRepository {
  const StartupRepositoryImpl(this._datasource);

  final StartupLocalDatasource _datasource;

  @override
  Future<StartupDestination> initialize() async {
    await _datasource.initialize();
    return StartupDestination.login;
  }
}
