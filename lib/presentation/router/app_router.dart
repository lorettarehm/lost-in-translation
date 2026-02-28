// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';
import '../pages/conversation_page.dart';
import '../pages/home_page.dart';
import '../pages/onboarding_page.dart';
import '../pages/settings_page.dart';

/// Riverpod provider that exposes the configured [GoRouter].
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: _redirect,
    routes: [
      GoRoute(
        path: '/',
        builder: (_, __) => const HomePage(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/conversation/:id',
        builder: (_, state) {
          final id = state.pathParameters['id'] ?? 'new';
          return ConversationPage(conversationId: id);
        },
      ),
      GoRoute(
        path: '/settings',
        builder: (_, __) => const SettingsPage(),
      ),
    ],
  );
});

/// Global redirect: show onboarding if never completed.
Future<String?> _redirect(_, GoRouterState state) async {
  final prefs = await SharedPreferences.getInstance();
  final done = prefs.getBool(PreferenceKeys.onboardingComplete) ?? false;

  if (!done && state.matchedLocation != '/onboarding') {
    return '/onboarding';
  }
  return null;
}
