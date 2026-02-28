// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:freezed_annotation/freezed_annotation.dart';

part 'sentiment_result.freezed.dart';

/// Emotion labels that the on-device model can produce.
enum EmotionLabel {
  joy,
  sadness,
  anger,
  fear,
  surprise,
  disgust,
  neutral,
}

/// Domain entity for a sentiment / emotion analysis result.
@freezed
class SentimentResult with _$SentimentResult {
  const factory SentimentResult({
    /// Primary predicted emotion.
    required EmotionLabel label,

    /// Confidence score for [label] in [0.0, 1.0].
    required double score,

    /// Full probability distribution across all [EmotionLabel] values.
    @Default({}) Map<String, double> distribution,

    /// Inference latency in milliseconds.
    int? latencyMs,
  }) = _SentimentResult;
}
