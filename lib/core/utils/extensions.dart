// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';

/// Dart extensions used throughout the application.
library extensions;

// ---------------------------------------------------------------------------
// String extensions
// ---------------------------------------------------------------------------

extension StringX on String {
  /// Returns `true` if the string is not empty after trimming whitespace.
  bool get isNotBlank => trim().isNotEmpty;

  /// Capitalises the first character of the string.
  String get capitalised =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';

  /// Truncates the string to [maxLength] characters and appends [suffix].
  String truncate(int maxLength, {String suffix = '…'}) =>
      length <= maxLength ? this : '${substring(0, maxLength)}$suffix';
}

// ---------------------------------------------------------------------------
// DateTime extensions
// ---------------------------------------------------------------------------

extension DateTimeX on DateTime {
  /// Returns a human-readable relative time label (e.g. "just now", "2m ago").
  String get relativeLabel {
    final diff = DateTime.now().difference(this);
    if (diff.inSeconds < 60) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return '${day.toString().padLeft(2, '0')}/'
        '${month.toString().padLeft(2, '0')}/$year';
  }

  /// Returns an ISO-8601 string representation.
  String get iso8601 => toIso8601String();
}

// ---------------------------------------------------------------------------
// BuildContext extensions
// ---------------------------------------------------------------------------

extension BuildContextX on BuildContext {
  /// Convenient access to [ThemeData].
  ThemeData get theme => Theme.of(this);

  /// Convenient access to [ColorScheme].
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Convenient access to [TextTheme].
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Convenient access to [MediaQueryData].
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  /// Screen width in logical pixels.
  double get screenWidth => MediaQuery.of(this).size.width;

  /// Screen height in logical pixels.
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Whether the device is in dark mode.
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}

// ---------------------------------------------------------------------------
// List extensions
// ---------------------------------------------------------------------------

extension ListX<T> on List<T> {
  /// Returns `null` if the list is empty, otherwise the first element.
  T? get firstOrNull => isEmpty ? null : first;

  /// Returns `null` if the list is empty, otherwise the last element.
  T? get lastOrNull => isEmpty ? null : last;
}
