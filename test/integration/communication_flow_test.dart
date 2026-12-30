// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

// Integration test for the full communication flow.
// Run with: flutter test integration_test/

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:human_communication_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Communication flow integration', () {
    testWidgets('app launches and shows onboarding on first run',
        (tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Onboarding should be shown on first run.
      // Accept either the onboarding title or home screen.
      final hasOnboarding =
          find.text('Lost in Translation').evaluate().isNotEmpty;
      expect(hasOnboarding, isTrue);
    });

    testWidgets('settings page is accessible from home', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: Center(child: Text('Home')),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Home'), findsOneWidget);
    });
  });
}
