// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/utils/logger.dart';
import 'presentation/router/app_router.dart';
import 'presentation/theme/app_theme.dart';
import 'presentation/providers/theme_provider.dart';

/// Entry point for the Human Communication App.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  AppLogger.instance.i('Starting Human Communication App');

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

/// Root widget of the application.
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final themeVariant = ref.watch(accessibleThemeVariantProvider);
    final router = ref.watch(appRouterProvider);

    final (theme, darkTheme) = switch (themeVariant) {
      AccessibleThemeVariant.standard => (AppTheme.lightTheme, AppTheme.darkTheme),
      AccessibleThemeVariant.highContrast => (
          AppTheme.highContrastTheme,
          AppTheme.highContrastTheme,
        ),
      AccessibleThemeVariant.sensoryFriendly => (
          AppTheme.sensoryFriendlyTheme,
          AppTheme.sensoryFriendlyTheme,
        ),
    };

    return MaterialApp.router(
      title: 'Lost in Translation',
      debugShowCheckedModeBanner: false,

      // Routing
      routerConfig: router,

      // Theming
      theme: theme,
      darkTheme: darkTheme,
      themeMode: themeMode,

      // Localizations
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('es'),
      ],

      // Accessibility
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: MediaQuery.textScalerOf(context).clamp(
              minScaleFactor: 0.85,
              maxScaleFactor: 2.0,
            ),
          ),
          child: child!,
        );
      },
    );
  }
}
