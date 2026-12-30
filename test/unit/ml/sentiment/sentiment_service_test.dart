// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';

import 'package:human_communication_app/domain/entities/sentiment_result.dart';
import 'package:human_communication_app/ml/sentiment/sentiment_service.dart';

void main() {
  late StubSentimentService service;

  setUp(() => service = StubSentimentService());

  group('StubSentimentService', () {
    test('returns neutral sentiment for any input', () async {
      final result = await service.analyze('I am happy today!');

      expect(result.label, EmotionLabel.neutral);
      expect(result.score, greaterThan(0));
      expect(result.score, lessThanOrEqualTo(1.0));
    });

    test('returns a result even for empty string', () async {
      final result = await service.analyze('');
      expect(result.label, EmotionLabel.neutral);
    });

    test('latencyMs is set', () async {
      final result = await service.analyze('some text');
      expect(result.latencyMs, isNotNull);
      expect(result.latencyMs!, greaterThanOrEqualTo(0));
    });
  });
}
