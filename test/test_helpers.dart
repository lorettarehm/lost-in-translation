// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:human_communication_app/domain/entities/conversation.dart';
import 'package:human_communication_app/domain/entities/message.dart';
import 'package:human_communication_app/domain/entities/sentiment_result.dart';
import 'package:human_communication_app/domain/entities/user_profile.dart';

// ---------------------------------------------------------------------------
// Test data builders
// ---------------------------------------------------------------------------

/// Creates a test [Message] with sensible defaults.
Message buildTestMessage({
  String id = 'msg-001',
  String conversationId = 'conv-001',
  String content = 'Hello, how are you?',
  String role = 'user',
  DateTime? createdAt,
  String? sentimentLabel,
  double? sentimentScore,
}) {
  return Message(
    id: id,
    conversationId: conversationId,
    content: content,
    role: role,
    createdAt: createdAt ?? DateTime(2024, 1, 1, 12, 0),
    sentimentLabel: sentimentLabel,
    sentimentScore: sentimentScore,
  );
}

/// Creates a test [Conversation] with sensible defaults.
Conversation buildTestConversation({
  String id = 'conv-001',
  String title = 'Test Conversation',
  DateTime? createdAt,
  DateTime? updatedAt,
  List<Message> messages = const [],
}) {
  final now = DateTime(2024, 1, 1, 12, 0);
  return Conversation(
    id: id,
    title: title,
    createdAt: createdAt ?? now,
    updatedAt: updatedAt ?? now,
    messages: messages,
  );
}

/// Creates a test [SentimentResult].
SentimentResult buildTestSentimentResult({
  EmotionLabel label = EmotionLabel.neutral,
  double score = 0.9,
  int latencyMs = 42,
}) {
  return SentimentResult(
    label: label,
    score: score,
    latencyMs: latencyMs,
  );
}

/// Creates a test [UserProfile].
UserProfile buildTestUserProfile({
  String id = 'user-001',
  String? displayName = 'Test User',
}) {
  final now = DateTime(2024, 1, 1);
  return UserProfile(
    id: id,
    displayName: displayName,
    createdAt: now,
    updatedAt: now,
  );
}

// ---------------------------------------------------------------------------
// Riverpod test helpers
// ---------------------------------------------------------------------------

/// Creates a fresh [ProviderContainer] with optional override list.
ProviderContainer makeContainer({
  List<Override> overrides = const [],
}) {
  final container = ProviderContainer(overrides: overrides);
  addTearDown(container.dispose);
  return container;
}
