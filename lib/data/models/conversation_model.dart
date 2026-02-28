// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'message_model.dart';

part 'conversation_model.freezed.dart';
part 'conversation_model.g.dart';

/// Data-layer model for a conversation thread.
@freezed
class ConversationModel with _$ConversationModel {
  const factory ConversationModel({
    /// Unique identifier (UUID v4).
    required String id,

    /// Decrypted conversation title.
    required String title,

    /// Creation timestamp (epoch milliseconds).
    required int createdAt,

    /// Last-updated timestamp (epoch milliseconds).
    required int updatedAt,

    /// Ordered list of messages in the conversation.
    @Default([]) List<MessageModel> messages,

    /// Arbitrary JSON metadata for extensibility.
    @Default({}) Map<String, dynamic> metadata,
  }) = _ConversationModel;

  factory ConversationModel.fromJson(Map<String, dynamic> json) =>
      _$ConversationModelFromJson(json);
}
