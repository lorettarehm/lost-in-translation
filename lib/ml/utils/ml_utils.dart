// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'dart:math' as math;

/// Utility helpers shared across the ML pipeline.
library ml_utils;

/// Simple whitespace tokeniser that splits on word boundaries.
///
/// Returns a list of lower-cased tokens with punctuation stripped.
List<String> tokenize(String text) {
  if (text.trim().isEmpty) return [];
  return text
      .toLowerCase()
      .replaceAll(RegExp(r"[^\w\s']"), ' ')
      .split(RegExp(r'\s+'))
      .where((t) => t.isNotEmpty)
      .toList();
}

/// Truncates [tokens] to [maxLength] for models with a fixed context window.
List<String> truncateTokens(List<String> tokens, int maxLength) {
  if (tokens.length <= maxLength) return tokens;
  return tokens.sublist(0, maxLength);
}

/// Normalises a raw logits vector to probabilities using softmax.
List<double> softmax(List<double> logits) {
  if (logits.isEmpty) return [];
  final maxLogit = logits.reduce((a, b) => a > b ? a : b);
  final exps = logits.map((l) => math.exp(l - maxLogit)).toList();
  final sum = exps.reduce((a, b) => a + b);
  return exps.map((e) => e / sum).toList();
}

/// Returns the index of the maximum value in [values].
int argmax(List<double> values) {
  if (values.isEmpty) throw ArgumentError('values must not be empty');
  int maxIdx = 0;
  for (int i = 1; i < values.length; i++) {
    if (values[i] > values[maxIdx]) maxIdx = i;
  }
  return maxIdx;
}
