// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/sentiment_result.dart';

part 'sentiment_model.freezed.dart';
part 'sentiment_model.g.dart';

/// Data-layer model for a sentiment / emotion analysis result.
@freezed
class SentimentModel with _$SentimentModel {
  const factory SentimentModel({
    /// Primary sentiment label.
    required EmotionLabel label,

    /// Confidence score for [label] in range [0.0, 1.0].
    required double score,

    /// Full distribution over all [EmotionLabel] values.
    @Default({}) Map<String, double> distribution,

    /// Input text that was analysed (truncated for privacy logging).
    String? inputSnippet,

    /// Inference latency in milliseconds.
    int? latencyMs,
  }) = _SentimentModel;

  factory SentimentModel.fromJson(Map<String, dynamic> json) =>
      _$SentimentModelFromJson(json);
}
