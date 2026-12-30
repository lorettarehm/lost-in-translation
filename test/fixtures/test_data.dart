// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

/// Static test fixtures and factory helpers for use across all test suites.
library test_data;

import 'package:human_communication_app/domain/entities/conversation.dart';
import 'package:human_communication_app/domain/entities/message.dart';
import 'package:human_communication_app/domain/entities/sentiment_result.dart';

// ---------------------------------------------------------------------------
// Fixed timestamp for deterministic tests
// ---------------------------------------------------------------------------

final kTestTime = DateTime(2024, 1, 1, 12, 0);

// ---------------------------------------------------------------------------
// Message fixtures
// ---------------------------------------------------------------------------

final kUserMessage = Message(
  id: 'msg-user-001',
  conversationId: 'conv-001',
  content: 'Can you help me communicate better?',
  role: 'user',
  createdAt: kTestTime,
);

final kAssistantMessage = Message(
  id: 'msg-asst-001',
  conversationId: 'conv-001',
  content: 'Of course! I can help you express yourself more clearly.',
  role: 'assistant',
  createdAt: kTestTime.add(const Duration(seconds: 2)),
);

final kMessageWithSentiment = Message(
  id: 'msg-sent-001',
  conversationId: 'conv-001',
  content: 'I am really frustrated right now.',
  role: 'user',
  createdAt: kTestTime,
  sentimentLabel: 'anger',
  sentimentScore: 0.82,
);

// ---------------------------------------------------------------------------
// Conversation fixtures
// ---------------------------------------------------------------------------

final kEmptyConversation = Conversation(
  id: 'conv-empty',
  title: 'New Conversation',
  createdAt: kTestTime,
  updatedAt: kTestTime,
);

final kConversationWithMessages = Conversation(
  id: 'conv-001',
  title: 'Help with communication',
  createdAt: kTestTime,
  updatedAt: kTestTime.add(const Duration(seconds: 2)),
  messages: [kUserMessage, kAssistantMessage],
);

// ---------------------------------------------------------------------------
// Sentiment fixtures
// ---------------------------------------------------------------------------

const kNeutralSentiment = SentimentResult(
  label: EmotionLabel.neutral,
  score: 0.9,
  latencyMs: 45,
);

const kJoySentiment = SentimentResult(
  label: EmotionLabel.joy,
  score: 0.93,
  latencyMs: 38,
);

const kAngerSentiment = SentimentResult(
  label: EmotionLabel.anger,
  score: 0.82,
  latencyMs: 41,
);

// ---------------------------------------------------------------------------
// Raw DB row fixtures
// ---------------------------------------------------------------------------

Map<String, dynamic> rawMessageRow({
  String id = 'msg-001',
  String conversationId = 'conv-001',
  String encryptedContent = 'iv123:cipher456',
  String role = 'user',
  int? createdAtMs,
}) {
  return {
    'id': id,
    'conversation_id': conversationId,
    'content_encrypted': encryptedContent,
    'role': role,
    'created_at': createdAtMs ?? kTestTime.millisecondsSinceEpoch,
    'sentiment_label': null,
    'sentiment_score': null,
  };
}
