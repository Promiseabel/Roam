import 'dart:developer' as developer;

/// Centralized logging wrapper. Never use `print()` in the codebase.
abstract final class AppLogger {
  static void info(String message, {String? tag}) {
    developer.log(message, name: tag ?? 'INFO');
  }

  static void warning(String message, {String? tag}) {
    developer.log(message, name: tag ?? 'WARNING');
  }

  static void error(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      message,
      name: tag ?? 'ERROR',
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void debug(String message, {String? tag}) {
    developer.log(message, name: tag ?? 'DEBUG');
  }
}
