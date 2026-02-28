// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/injection.dart';
import '../entities/conversation.dart';
import '../repositories/conversation_repository.dart';

/// Use case: fetch all conversations ordered by last-updated.
class GetConversations {
  const GetConversations(this._repository);

  final ConversationRepository _repository;

  Future<List<Conversation>> call() => _repository.getConversations();
}

/// Riverpod provider for [GetConversations].
final getConversationsProvider = Provider<GetConversations>(
  (ref) => GetConversations(ref.watch(conversationRepositoryProvider)),
);
