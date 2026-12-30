// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/logger.dart';

/// Represents a detected pattern in user communication behaviour.
class CommunicationPattern {
  const CommunicationPattern({
    required this.type,
    required this.frequency,
    this.context,
  });

  /// Pattern type label (e.g. 'direct', 'hedging', 'apologetic').
  final String type;

  /// How often this pattern was observed (0.0 – 1.0 relative frequency).
  final double frequency;

  /// Optional contextual note.
  final String? context;
}

/// Detects recurring patterns in a user's message history.
class PatternRecognizer {
  /// Analyses [messages] and returns detected [CommunicationPattern] list.
  ///
  /// Currently a stub; replace with n-gram / embedding-based analysis.
  List<CommunicationPattern> analyze(List<String> messages) {
    if (messages.isEmpty) return [];

    AppLogger.instance.d(
      'PatternRecognizer: analysing ${messages.length} messages',
    );

    // Stub: detect hedging language.
    final hedgeWords = ['maybe', 'perhaps', 'sort of', 'kind of', 'I think'];
    final hedgeCount = messages
        .where(
          (m) => hedgeWords.any((w) => m.toLowerCase().contains(w)),
        )
        .length;

    if (hedgeCount == 0) return [];

    return [
      CommunicationPattern(
        type: 'hedging',
        frequency: hedgeCount / messages.length,
        context: 'User frequently uses hedging language',
      ),
    ];
  }
}

/// Riverpod provider for [PatternRecognizer].
final patternRecognizerProvider = Provider<PatternRecognizer>(
  (_) => PatternRecognizer(),
);
