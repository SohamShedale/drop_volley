/// Contract for logging diagnostic and error information across the application.
abstract interface class AppLogger {
  void trace(String message, {Object? error, StackTrace? stackTrace});

  void debug(String message, {Object? error, StackTrace? stackTrace});

  void info(String message, {Object? error, StackTrace? stackTrace});

  void warning(String message, {Object? error, StackTrace? stackTrace});

  void error(String message, {Object? error, StackTrace? stackTrace});

  void fatal(String message, {Object? error, StackTrace? stackTrace});
}
