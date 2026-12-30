// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:freezed_annotation/freezed_annotation.dart';

import 'message.dart';

part 'conversation.freezed.dart';

/// Domain entity representing a conversation thread.
@freezed
class Conversation with _$Conversation {
  const factory Conversation({
    /// Unique identifier (UUID v4).
    required String id,

    /// Human-readable conversation title.
    required String title,

    /// When the conversation was created.
    required DateTime createdAt,

    /// When the conversation was last updated.
    required DateTime updatedAt,

    /// Ordered messages in this conversation.
    @Default([]) List<Message> messages,
  }) = _Conversation;
}
