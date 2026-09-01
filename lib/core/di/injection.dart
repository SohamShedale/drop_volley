import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:get_it/get_it.dart';

/// Global service locator instance for dependency injection across the app.
final GetIt getIt = GetIt.instance;

/// Registers all core singletons, cubit, repositories, and services with [getIt]
///
/// Must be invoked before [runApp] in `main.dart` to ensure all runtime
/// dependencies are available
Future<void> configureDependencies() async {
  getIt.registerLazySingleton<SettingsCubit>(() => SettingsCubit());
}
