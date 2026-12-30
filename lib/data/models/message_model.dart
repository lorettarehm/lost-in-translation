// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_model.freezed.dart';
part 'message_model.g.dart';

/// Data-layer model for a single chat message.
///
/// Fields that are persisted encrypted (content) are stored as plain text
/// inside the model after decryption; the repository layer handles
/// encrypt/decrypt before reads/writes.
@freezed
class MessageModel with _$MessageModel {
  const factory MessageModel({
    /// Unique identifier (UUID v4).
    required String id,

    /// Parent conversation identifier.
    required String conversationId,

    /// Decrypted message content.
    required String content,

    /// Author role: 'user' | 'assistant' | 'system'.
    required String role,

    /// Creation timestamp (epoch milliseconds).
    required int createdAt,

    /// Optional sentiment label from analysis pipeline.
    String? sentimentLabel,

    /// Optional sentiment confidence score [0.0, 1.0].
    double? sentimentScore,

    /// Arbitrary JSON metadata for extensibility.
    @Default({}) Map<String, dynamic> metadata,
  }) = _MessageModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);
}
