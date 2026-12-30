// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/extensions.dart';
import '../../domain/entities/message.dart';
import '../providers/conversation_provider.dart';
import '../providers/sentiment_provider.dart';
import '../widgets/communication_input.dart';
import '../widgets/message_bubble.dart';
import '../widgets/sentiment_indicator.dart';

/// Conversation / chat page.
class ConversationPage extends ConsumerWidget {
  const ConversationPage({
    super.key,
    required this.conversationId,
  });

  /// 'new' for a fresh conversation, or an existing UUID.
  final String conversationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(conversationListProvider);
    final sentimentState = ref.watch(sentimentProvider);

    final conversation = state.conversations
        .where((c) => c.id == conversationId)
        .firstOrNull;

    return Scaffold(
      appBar: AppBar(
        title: Text(conversation?.title ?? 'New Conversation'),
        actions: [
          if (sentimentState.result != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: SentimentIndicator(result: sentimentState.result!),
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: _buildMessageList(context, conversation?.messages ?? [])),
          if (sentimentState.isAnalysing)
            const LinearProgressIndicator(minHeight: 2),
          CommunicationInput(
            onSubmit: (_) {},
            onChanged: (text) =>
                ref.read(sentimentProvider.notifier).analyse(text),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageList(BuildContext context, List<Message> messages) {
    if (messages.isEmpty) {
      return const Center(
        child: Semantics(
          label: 'No messages yet. Type below to start the conversation.',
          child: Text('Start the conversation…'),
        ),
      );
    }

    return ListView.builder(
      reverse: true,
      padding: const EdgeInsets.all(12),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final msg = messages[messages.length - 1 - index];
        return MessageBubble(
          content: msg.content,
          isUser: msg.role == 'user',
          sentimentLabel: msg.sentimentLabel,
          timestamp: msg.createdAt,
        );
      },
    );
  }
}
