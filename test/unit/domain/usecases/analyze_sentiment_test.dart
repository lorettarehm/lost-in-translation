// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:human_communication_app/domain/entities/sentiment_result.dart';
import 'package:human_communication_app/domain/usecases/analyze_sentiment.dart';
import 'package:human_communication_app/ml/sentiment/sentiment_service.dart';

@GenerateMocks([SentimentService])
import 'analyze_sentiment_test.mocks.dart';

void main() {
  late MockSentimentService mockService;
  late AnalyzeSentiment useCase;

  setUp(() {
    mockService = MockSentimentService();
    useCase = AnalyzeSentiment(mockService);
  });

  group('AnalyzeSentiment use case', () {
    test('returns neutral result for empty text without calling service',
        () async {
      final result = await useCase(const AnalyzeSentimentParams(text: '  '));

      expect(result.label, EmotionLabel.neutral);
      verifyNever(mockService.analyze(any));
    });

    test('delegates to sentiment service for non-empty text', () async {
      const expected = SentimentResult(
        label: EmotionLabel.joy,
        score: 0.95,
      );
      when(mockService.analyze('Hello!')).thenAnswer((_) async => expected);

      final result =
          await useCase(const AnalyzeSentimentParams(text: 'Hello!'));

      expect(result.label, EmotionLabel.joy);
      expect(result.score, 0.95);
      verify(mockService.analyze('Hello!')).called(1);
    });

    test('propagates service exceptions', () async {
      when(mockService.analyze(any)).thenThrow(Exception('model error'));

      expect(
        () => useCase(const AnalyzeSentimentParams(text: 'test')),
        throwsA(isA<Exception>()),
      );
    });
  });
}
