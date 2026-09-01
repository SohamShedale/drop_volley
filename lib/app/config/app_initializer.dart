import 'package:drop_volley/core/di/injection.dart';

/// Centralized application bootstrapper responsible for pre-run initialization tasks.
///
/// Coordinates essential asynchronous startup routines—such as service locator setup,
/// before the root widget is rendered.
///
/// Typical usage in `main.dart`:
/// ```dart
/// void main() async {
///   WidgetsFlutterBinding.ensureInitialized();
///   await AppInitializer.initialize();
///   runApp(const MyApp());
/// }
/// ```
final class AppInitializer {
  AppInitializer._();

  /// Executes all required asynchronous startup procedures sequentially.
  static Future<void> initialize() async {
    await configureDependencies();
  }
}
