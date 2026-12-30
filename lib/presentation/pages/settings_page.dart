// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/di/injection.dart';
import '../../core/utils/logger.dart';
import '../providers/theme_provider.dart';

/// Settings page for theme, accessibility, and privacy options.
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final variant = ref.watch(accessibleThemeVariantProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          _SectionHeader(label: 'Appearance'),
          _ThemeTile(current: themeMode, ref: ref),
          const Divider(),
          _SectionHeader(label: 'Accessibility'),
          SwitchListTile(
            title: const Text('High contrast mode'),
            subtitle: const Text('Increases text and UI contrast'),
            value: variant == AccessibleThemeVariant.highContrast,
            onChanged: (v) => ref
                .read(accessibleThemeVariantProvider.notifier)
                .setVariant(
                  v
                      ? AccessibleThemeVariant.highContrast
                      : AccessibleThemeVariant.standard,
                ),
          ),
          SwitchListTile(
            title: const Text('Sensory-friendly mode'),
            subtitle: const Text('Reduces animations and strong colors'),
            value: variant == AccessibleThemeVariant.sensoryFriendly,
            onChanged: (v) => ref
                .read(accessibleThemeVariantProvider.notifier)
                .setVariant(
                  v
                      ? AccessibleThemeVariant.sensoryFriendly
                      : AccessibleThemeVariant.standard,
                ),
          ),
          const Divider(),
          _SectionHeader(label: 'Privacy'),
          ListTile(
            leading: const Icon(Icons.lock_outline),
            title: const Text('All data is stored locally'),
            subtitle: const Text('No data ever leaves your device'),
          ),
          ListTile(
            leading: const Icon(Icons.delete_forever_outlined),
            title: const Text('Delete all data'),
            textColor: Theme.of(context).colorScheme.error,
            iconColor: Theme.of(context).colorScheme.error,
            onTap: () => _confirmDeleteAll(context, ref),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteAll(BuildContext context, WidgetRef ref) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete all data?'),
        content: const Text(
          'This will permanently delete all conversations and cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await _deleteAllData(context, ref);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteAllData(BuildContext context, WidgetRef ref) async {
    try {
      final dbSource = ref.read(databaseDatasourceProvider);
      final db = await dbSource.database;
      await db.transaction((txn) async {
        await txn.delete(DatabaseConstants.messagesTable);
        await txn.delete(DatabaseConstants.conversationsTable);
        await txn.delete(DatabaseConstants.userProfilesTable);
      });

      final encryption = ref.read(encryptionDatasourceProvider);
      await encryption.rotateKey();

      final prefs = await ref.read(sharedPreferencesProvider.future);
      final themeModeName = ref.read(themeModeProvider).name;
      await prefs.clear();
      await prefs.setString(PreferenceKeys.themeMode, themeModeName);
      await prefs.setBool(PreferenceKeys.onboardingComplete, true);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('All local data has been deleted.')),
        );
      }
    } catch (e, st) {
      AppLogger.instance.e('Failed to delete local data', e, st);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to delete data. Please retry.')),
        );
      }
    }
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}

class _ThemeTile extends StatelessWidget {
  const _ThemeTile({required this.current, required this.ref});
  final ThemeMode current;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.brightness_6_outlined),
      title: const Text('Theme'),
      trailing: DropdownButton<ThemeMode>(
        value: current,
        underline: const SizedBox(),
        items: ThemeMode.values
            .map(
              (m) => DropdownMenuItem(
                value: m,
                child: Text(m.name[0].toUpperCase() + m.name.substring(1)),
              ),
            )
            .toList(),
        onChanged: (m) {
          if (m != null) ref.read(themeModeProvider.notifier).setThemeMode(m);
        },
      ),
    );
  }
}
