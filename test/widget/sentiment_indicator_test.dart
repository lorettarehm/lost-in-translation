// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../lib/domain/entities/sentiment_result.dart';
import '../../lib/presentation/widgets/sentiment_indicator.dart';

void main() {
  Widget buildIndicator(SentimentResult result) {
    return MaterialApp(
      home: Scaffold(
        body: SentimentIndicator(result: result),
      ),
    );
  }

  group('SentimentIndicator widget', () {
    testWidgets('renders emotion label', (tester) async {
      const result = SentimentResult(label: EmotionLabel.joy, score: 0.92);
      await tester.pumpWidget(buildIndicator(result));

      expect(find.textContaining('Joy'), findsOneWidget);
    });

    testWidgets('renders confidence percentage', (tester) async {
      const result = SentimentResult(label: EmotionLabel.sadness, score: 0.75);
      await tester.pumpWidget(buildIndicator(result));

      expect(find.textContaining('75%'), findsOneWidget);
    });

    testWidgets('has accessible semantics label', (tester) async {
      const result = SentimentResult(label: EmotionLabel.anger, score: 0.88);
      await tester.pumpWidget(buildIndicator(result));

      final semantics =
          tester.getSemantics(find.byType(SentimentIndicator));
      expect(semantics.label, contains('anger'));
      expect(semantics.label, contains('88'));
    });

    testWidgets('renders emoji for joy emotion', (tester) async {
      const result = SentimentResult(label: EmotionLabel.joy, score: 0.9);
      await tester.pumpWidget(buildIndicator(result));

      expect(find.text('😊'), findsOneWidget);
    });

    testWidgets('renders emoji for neutral emotion', (tester) async {
      const result = SentimentResult(label: EmotionLabel.neutral, score: 0.8);
      await tester.pumpWidget(buildIndicator(result));

      expect(find.text('😐'), findsOneWidget);
    });
  });
}
