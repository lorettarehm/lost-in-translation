// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/logger.dart';
import 'pattern_recognizer.dart';

/// Tracks user interaction history and adapts LLM prompts accordingly.
class AdaptiveLearning {
  AdaptiveLearning(this._recognizer);

  final PatternRecognizer _recognizer;

  final List<String> _history = [];

  /// Records a new user message for pattern analysis.
  void recordMessage(String message) {
    _history.add(message);
    // Keep at most 200 recent messages to cap memory usage.
    if (_history.length > 200) _history.removeAt(0);
  }

  /// Returns a personalised prompt prefix based on detected patterns.
  String buildPersonalisedPromptPrefix() {
    if (_history.isEmpty) return '';

    final patterns = _recognizer.analyze(_history);
    if (patterns.isEmpty) return '';

    final dominant = patterns.reduce(
      (a, b) => a.frequency > b.frequency ? a : b,
    );

    AppLogger.instance.d(
      'AdaptiveLearning: dominant pattern = ${dominant.type}',
    );

    return switch (dominant.type) {
      'hedging' =>
        'The user tends to hedge. Help them express ideas more directly. ',
      _ => '',
    };
  }

  /// Clears the recorded history (e.g. on user request or privacy wipe).
  void clearHistory() => _history.clear();
}

/// Riverpod provider for [AdaptiveLearning].
final adaptiveLearningProvider = Provider<AdaptiveLearning>(
  (ref) => AdaptiveLearning(ref.watch(patternRecognizerProvider)),
);
