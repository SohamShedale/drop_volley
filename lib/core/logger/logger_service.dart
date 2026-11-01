import 'dart:async';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

final class LoggerService implements AppLogger {
  LoggerService()
    : _logger = Logger(
        printer: PrettyPrinter(
          methodCount: 1,
          errorMethodCount: 5,
          lineLength: 80,
          colors: true,
          printEmojis: true,
          dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
        ),
        level: kReleaseMode ? Level.off : Level.debug,
      );

  final Logger _logger;

  final FirebaseCrashlytics _crashlytics = FirebaseCrashlytics.instance;

  void _recordNonFatal(String message, {Object? error, StackTrace? stackTrace}) {
    if (error == null) {
      unawaited(_crashlytics.log(message));
      return;
    }

    unawaited(_crashlytics.recordError(error, stackTrace ?? StackTrace.current, reason: message, fatal: false));
  }

  @override
  void trace(String message, {Object? error, StackTrace? stackTrace}) {
    _logger.t(message, error: error, stackTrace: stackTrace);
    unawaited(_crashlytics.log('TRACE: $message'));
  }

  @override
  void debug(String message, {Object? error, StackTrace? stackTrace}) {
    _logger.d(message, error: error, stackTrace: stackTrace);
    unawaited(_crashlytics.log('DEBUG: $message'));
  }

  @override
  void info(String message, {Object? error, StackTrace? stackTrace}) {
    _logger.i(message, error: error, stackTrace: stackTrace);
    unawaited(_crashlytics.log('INFO: $message'));
  }

  @override
  void warning(String message, {Object? error, StackTrace? stackTrace}) {
    _logger.w(message, error: error, stackTrace: stackTrace);

    if (error != null) {
      _recordNonFatal(message, error: error, stackTrace: stackTrace);
    } else {
      unawaited(_crashlytics.log('WARNING: $message'));
    }
  }

  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) {
    _logger.e(message, error: error, stackTrace: stackTrace);
    _recordNonFatal(message, error: error, stackTrace: stackTrace);
  }

  @override
  void fatal(String message, {Object? error, StackTrace? stackTrace}) {
    _logger.f(message, error: error, stackTrace: stackTrace);

    unawaited(
      _crashlytics.recordError(
        error ?? StateError(message),
        stackTrace ?? StackTrace.current,
        reason: message,
        fatal: true,
      ),
    );
  }
}
