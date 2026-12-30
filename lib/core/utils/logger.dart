// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:logger/logger.dart';

/// Centralised application logger.
///
/// Wraps the [Logger] package and exposes a singleton [instance] that
/// can be used across all layers without needing Riverpod injection.
class AppLogger {
  AppLogger._();

  static final AppLogger _instance = AppLogger._();

  /// Singleton accessor.
  static AppLogger get instance => _instance;

  final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
    ),
    level: Level.debug,
  );

  /// Logs a verbose / trace message.
  void v(dynamic message, [dynamic error, StackTrace? stackTrace]) =>
      _logger.t(message, error: error, stackTrace: stackTrace);

  /// Logs a debug message.
  void d(dynamic message, [dynamic error, StackTrace? stackTrace]) =>
      _logger.d(message, error: error, stackTrace: stackTrace);

  /// Logs an informational message.
  void i(dynamic message, [dynamic error, StackTrace? stackTrace]) =>
      _logger.i(message, error: error, stackTrace: stackTrace);

  /// Logs a warning message.
  void w(dynamic message, [dynamic error, StackTrace? stackTrace]) =>
      _logger.w(message, error: error, stackTrace: stackTrace);

  /// Logs an error message.
  void e(dynamic message, [dynamic error, StackTrace? stackTrace]) =>
      _logger.e(message, error: error, stackTrace: stackTrace);

  /// Logs a fatal / wtf message.
  void f(dynamic message, [dynamic error, StackTrace? stackTrace]) =>
      _logger.f(message, error: error, stackTrace: stackTrace);
}
