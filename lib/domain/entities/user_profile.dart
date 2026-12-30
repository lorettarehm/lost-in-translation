// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';

/// Domain entity for a local user profile.
///
/// All identifying information is optional to support anonymous usage.
@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    /// Unique identifier (UUID v4).
    required String id,

    /// Optional display name.
    String? displayName,

    /// Preferred theme: 'light' | 'dark' | 'highContrast' | 'sensoryFriendly'.
    @Default('light') String preferredTheme,

    /// Whether adaptive learning is enabled.
    @Default(true) bool adaptiveLearningEnabled,

    /// Whether sentiment analysis is shown in the UI.
    @Default(true) bool sentimentVisible,

    /// When the profile was created.
    required DateTime createdAt,

    /// When the profile was last updated.
    required DateTime updatedAt,
  }) = _UserProfile;
}
