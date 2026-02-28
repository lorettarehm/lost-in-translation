// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:freezed_annotation/freezed_annotation.dart';

part 'message.freezed.dart';

/// Domain entity representing a single message in a conversation.
///
/// Pure Dart — no Flutter or data-layer dependencies.
@freezed
class Message with _$Message {
  const factory Message({
    /// Unique identifier (UUID v4).
    required String id,

    /// Identifier of the parent [Conversation].
    required String conversationId,

    /// Plain-text message content (already decrypted).
    required String content,

    /// Author role: 'user' | 'assistant' | 'system'.
    required String role,

    /// When the message was created.
    required DateTime createdAt,

    /// Optional sentiment label (e.g. 'joy', 'sadness').
    String? sentimentLabel,

    /// Optional sentiment confidence score [0.0, 1.0].
    double? sentimentScore,
  }) = _Message;
}
