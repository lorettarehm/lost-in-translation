// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/injection.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/conversation.dart';
import '../../domain/usecases/get_conversations.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

/// State for the conversation list screen.
class ConversationListState {
  const ConversationListState({
    this.conversations = const [],
    this.isLoading = false,
    this.error,
  });

  final List<Conversation> conversations;
  final bool isLoading;
  final String? error;

  ConversationListState copyWith({
    List<Conversation>? conversations,
    bool? isLoading,
    String? error,
  }) {
    return ConversationListState(
      conversations: conversations ?? this.conversations,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// ---------------------------------------------------------------------------
// Notifier
// ---------------------------------------------------------------------------

/// [StateNotifier] managing the list of conversations.
class ConversationListNotifier extends StateNotifier<ConversationListState> {
  ConversationListNotifier(this._getConversations)
      : super(const ConversationListState()) {
    _load();
  }

  final GetConversations _getConversations;

  Future<void> _load() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final conversations = await _getConversations();
      state = state.copyWith(conversations: conversations, isLoading: false);
    } catch (e, st) {
      AppLogger.instance.e('ConversationListNotifier _load failed', e, st);
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load conversations',
      );
    }
  }

  /// Refreshes the conversation list from the local database.
  Future<void> refresh() => _load();
}

// ---------------------------------------------------------------------------
// Providers
// ---------------------------------------------------------------------------

/// Provider for the conversation list notifier.
final conversationListProvider =
    StateNotifierProvider<ConversationListNotifier, ConversationListState>(
  (ref) => ConversationListNotifier(ref.watch(getConversationsProvider)),
);

/// Provider for the currently selected conversation id.
final selectedConversationIdProvider = StateProvider<String?>((ref) => null);
