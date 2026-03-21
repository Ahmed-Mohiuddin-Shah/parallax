import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

/// Log levels for filtering and categorizing log messages
enum LogLevel {
  debug,
  info,
  warning,
  error,
}

/// A simple logger utility using Flutter's native developer.log.
/// Only logs in debug mode - nothing is logged in release builds.
class AppLogger {
  /// Logs an info message. Only shown in debug mode.
  static void info(
    String message, {
    String? tag,
  }) {
    if (kDebugMode) {
      developer.log(
        message,
        name: tag ?? 'AppLogger',
        level: 800, // Info level
      );
    }
  }

  /// Logs an error message with optional error object and stack trace.
  /// Only shown in debug mode.
  static void error(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (kDebugMode) {
      developer.log(
        message,
        name: tag ?? 'AppLogger',
        level: 1000, // Severe/Error level
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
