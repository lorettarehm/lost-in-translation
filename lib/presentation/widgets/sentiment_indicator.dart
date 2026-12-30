// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';

import '../../domain/entities/sentiment_result.dart';

/// Compact chip showing the dominant emotion from sentiment analysis.
///
/// Colours are chosen to meet WCAG 2.1 AA (4.5:1) contrast ratios and
/// include an emoji/icon so the meaning is not conveyed by colour alone.
class SentimentIndicator extends StatelessWidget {
  const SentimentIndicator({
    super.key,
    required this.result,
  });

  final SentimentResult result;

  @override
  Widget build(BuildContext context) {
    final label = result.label;
    final (emoji, color, bgColor) = _emotionStyle(context, label);
    final pct = (result.score * 100).toStringAsFixed(0);

    return Semantics(
      label: 'Detected emotion: ${label.name}, confidence $pct percent',
      child: Chip(
        avatar: Text(emoji, style: const TextStyle(fontSize: 14)),
        label: Text(
          '${label.name[0].toUpperCase()}${label.name.substring(1)} $pct%',
          style: TextStyle(color: color, fontSize: 12),
        ),
        backgroundColor: bgColor,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        visualDensity: VisualDensity.compact,
      ),
    );
  }

  /// Returns (emoji, text colour, background colour) for [label].
  (String, Color, Color) _emotionStyle(
    BuildContext context,
    EmotionLabel label,
  ) {
    final cs = Theme.of(context).colorScheme;
    return switch (label) {
      EmotionLabel.joy => ('😊', cs.onTertiaryContainer, cs.tertiaryContainer),
      EmotionLabel.sadness => ('😢', cs.onSecondaryContainer, cs.secondaryContainer),
      EmotionLabel.anger => ('😠', cs.onErrorContainer, cs.errorContainer),
      EmotionLabel.fear => ('😨', cs.onSurface, cs.surfaceContainerHighest),
      EmotionLabel.surprise => ('😲', cs.onTertiaryContainer, cs.tertiaryContainer),
      EmotionLabel.disgust => ('😒', cs.onSurface, cs.surfaceContainerHighest),
      EmotionLabel.neutral => ('😐', cs.onSurface, cs.surfaceContainerHighest),
    };
  }
}
