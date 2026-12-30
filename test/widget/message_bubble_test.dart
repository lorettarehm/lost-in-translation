// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:human_communication_app/presentation/widgets/message_bubble.dart';

void main() {
  Widget buildBubble({
    required String content,
    required bool isUser,
    String? sentimentLabel,
    DateTime? timestamp,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: MessageBubble(
          content: content,
          isUser: isUser,
          sentimentLabel: sentimentLabel,
          timestamp: timestamp,
        ),
      ),
    );
  }

  group('MessageBubble widget', () {
    testWidgets('renders message content', (tester) async {
      await tester.pumpWidget(
        buildBubble(content: 'Hello world', isUser: true),
      );

      expect(find.text('Hello world'), findsOneWidget);
    });

    testWidgets('has semantics label for user message', (tester) async {
      await tester.pumpWidget(
        buildBubble(content: 'Hi there', isUser: true),
      );

      expect(
        find.bySemanticsLabel(RegExp(r'^You said: Hi there')),
        findsOneWidget,
      );
    });

    testWidgets('has semantics label for assistant message', (tester) async {
      await tester.pumpWidget(
        buildBubble(content: 'I can help', isUser: false),
      );

      expect(
        find.bySemanticsLabel(RegExp(r'^Assistant said: I can help')),
        findsOneWidget,
      );
    });

    testWidgets('includes sentiment in semantics label', (tester) async {
      await tester.pumpWidget(
        buildBubble(
          content: 'Great!',
          isUser: true,
          sentimentLabel: 'joy',
        ),
      );

      expect(
        find.bySemanticsLabel(RegExp(r'Detected emotion: joy')),
        findsOneWidget,
      );
    });

    testWidgets('renders timestamp when provided', (tester) async {
      final ts = DateTime(2024, 1, 1, 14, 30);
      await tester.pumpWidget(
        buildBubble(content: 'Hello', isUser: true, timestamp: ts),
      );

      expect(find.text('14:30'), findsOneWidget);
    });
  });
}
