// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/logger.dart';
import '../../domain/entities/sentiment_result.dart';
import '../../domain/usecases/analyze_sentiment.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

/// State for sentiment analysis of the current message draft.
class SentimentState {
  const SentimentState({
    this.result,
    this.isAnalysing = false,
    this.error,
  });

  final SentimentResult? result;
  final bool isAnalysing;
  final String? error;

  SentimentState copyWith({
    SentimentResult? result,
    bool? isAnalysing,
    String? error,
  }) {
    return SentimentState(
      result: result ?? this.result,
      isAnalysing: isAnalysing ?? this.isAnalysing,
      error: error,
    );
  }
}

// ---------------------------------------------------------------------------
// Notifier
// ---------------------------------------------------------------------------

/// [StateNotifier] that triggers on-device sentiment analysis.
class SentimentNotifier extends StateNotifier<SentimentState> {
  SentimentNotifier(this._analyze) : super(const SentimentState());

  final AnalyzeSentiment _analyze;

  /// Runs sentiment analysis on [text].
  Future<void> analyse(String text) async {
    if (text.trim().isEmpty) {
      state = const SentimentState();
      return;
    }
    state = state.copyWith(isAnalysing: true, error: null);
    try {
      final result = await _analyze(AnalyzeSentimentParams(text: text));
      state = state.copyWith(result: result, isAnalysing: false);
    } catch (e, st) {
      AppLogger.instance.e('SentimentNotifier analyse failed', e, st);
      state = state.copyWith(isAnalysing: false, error: 'Sentiment analysis failed');
    }
  }

  /// Clears the current result.
  void clear() => state = const SentimentState();
}

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

/// Provider for [SentimentNotifier].
final sentimentProvider =
    StateNotifierProvider<SentimentNotifier, SentimentState>(
  (ref) => SentimentNotifier(ref.watch(analyzeSentimentProvider)),
);
