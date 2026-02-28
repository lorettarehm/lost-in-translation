// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/sentiment_result.dart';
import 'sentiment_service.dart';

/// Classifies the dominant emotion from raw model logits.
///
/// In production this wraps the ONNX Runtime softmax output.
/// Currently delegates to [SentimentService] for unified logic.
class EmotionClassifier {
  const EmotionClassifier(this._service);

  final SentimentService _service;

  /// Classifies [text] and returns the top [EmotionLabel] with its score.
  Future<(EmotionLabel, double)> classify(String text) async {
    final result = await _service.analyze(text);
    return (result.label, result.score);
  }
}

/// Riverpod provider for [EmotionClassifier].
final emotionClassifierProvider = Provider<EmotionClassifier>(
  (ref) => EmotionClassifier(ref.watch(sentimentServiceProvider)),
);
