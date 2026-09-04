import 'package:drop_volley/core/constants/app_enums.dart';

abstract interface class StartupRepository {
  Future<StartupDestination> initialize();
}
