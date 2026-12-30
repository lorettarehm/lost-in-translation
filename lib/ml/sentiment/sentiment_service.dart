// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/logger.dart';
import '../../domain/entities/sentiment_result.dart';

/// Abstract interface for on-device sentiment / emotion analysis.
abstract interface class SentimentService {
  /// Analyses [text] and returns a [SentimentResult].
  Future<SentimentResult> analyze(String text);
}

/// Stub implementation used when the DistilBERT model is not yet available.
///
/// Always returns [EmotionLabel.neutral]. Replace with ONNX Runtime bindings.
class StubSentimentService implements SentimentService {
  @override
  Future<SentimentResult> analyze(String text) async {
    AppLogger.instance.d(
      'StubSentimentService: returning neutral (inputLength=${text.length})',
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));
    return const SentimentResult(
      label: EmotionLabel.neutral,
      score: 0.95,
      latencyMs: 50,
    );
  }
}

/// Riverpod provider for [SentimentService].
final sentimentServiceProvider = Provider<SentimentService>(
  (_) => StubSentimentService(),
);
