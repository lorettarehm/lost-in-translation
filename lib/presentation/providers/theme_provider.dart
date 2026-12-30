// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';

// ---------------------------------------------------------------------------
// Theme mode provider
// ---------------------------------------------------------------------------

/// Persisted theme mode provider (light / dark / system).
///
/// Reads the last-saved value from [SharedPreferences] on first access.
final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier();
});

/// Manages and persists the app [ThemeMode].
class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier() : super(ThemeMode.system) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(PreferenceKeys.themeMode);
    if (saved != null) {
      state = ThemeMode.values.firstWhere(
        (m) => m.name == saved,
        orElse: () => ThemeMode.system,
      );
    }
  }

  /// Updates the theme mode and persists it.
  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(PreferenceKeys.themeMode, mode.name);
  }
}

// ---------------------------------------------------------------------------
// Accessible theme variant provider
// ---------------------------------------------------------------------------

/// Named theme variants beyond standard light/dark.
enum AccessibleThemeVariant { standard, highContrast, sensoryFriendly }

/// Provider for the accessible theme variant.
final accessibleThemeVariantProvider =
    StateNotifierProvider<AccessibleThemeVariantNotifier, AccessibleThemeVariant>(
  (ref) => AccessibleThemeVariantNotifier(),
);

/// Notifier for [AccessibleThemeVariant].
class AccessibleThemeVariantNotifier
    extends StateNotifier<AccessibleThemeVariant> {
  AccessibleThemeVariantNotifier() : super(AccessibleThemeVariant.standard);

  void setVariant(AccessibleThemeVariant variant) => state = variant;
}
