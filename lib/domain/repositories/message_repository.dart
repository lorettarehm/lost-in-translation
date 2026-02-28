// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import '../entities/message.dart';

/// Abstract interface for message persistence operations.
///
/// Implementations live in the data layer and should handle
/// encryption, serialisation, and error mapping.
abstract interface class MessageRepository {
  /// Persists a new [message] and returns it (possibly with server-assigned fields).
  Future<Message> addMessage(Message message);

  /// Returns all messages belonging to [conversationId], ordered ascending by time.
  Future<List<Message>> getMessagesForConversation(String conversationId);

  /// Permanently removes the message identified by [messageId].
  Future<void> deleteMessage(String messageId);
}
