// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import '../entities/conversation.dart';

/// Abstract interface for conversation persistence operations.
abstract interface class ConversationRepository {
  /// Returns all conversations ordered by last-updated descending.
  Future<List<Conversation>> getConversations();

  /// Persists [conversation] and returns it.
  Future<Conversation> createConversation(Conversation conversation);

  /// Returns the conversation with [id], or `null` if not found.
  Future<Conversation?> getConversationById(String id);

  /// Permanently removes the conversation and its messages.
  Future<void> deleteConversation(String conversationId);
}
