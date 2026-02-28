// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../entities/sentiment_result.dart';
import '../../ml/sentiment/sentiment_service.dart';

/// Parameters for [AnalyzeSentiment].
class AnalyzeSentimentParams {
  const AnalyzeSentimentParams({required this.text});

  /// The plain-text input to analyse.
  final String text;
}

/// Use case: run on-device sentiment / emotion analysis on a text snippet.
class AnalyzeSentiment {
  const AnalyzeSentiment(this._service);

  final SentimentService _service;

  Future<SentimentResult> call(AnalyzeSentimentParams params) async {
    if (params.text.trim().isEmpty) {
      return const SentimentResult(
        label: EmotionLabel.neutral,
        score: 1.0,
      );
    }
    return _service.analyze(params.text);
  }
}

/// Riverpod provider for [AnalyzeSentiment].
final analyzeSentimentProvider = Provider<AnalyzeSentiment>(
  (ref) => AnalyzeSentiment(ref.watch(sentimentServiceProvider)),
);
