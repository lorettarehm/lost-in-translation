// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/utils/logger.dart';

/// Schedules and displays local (on-device) notifications.
///
/// No push / remote notifications are used in this app.
/// Swap the stub implementation for `flutter_local_notifications` in
/// production builds.
class NotificationService {
  bool _initialised = false;

  /// Initialises the notification channels / permissions.
  Future<void> initialise() async {
    if (_initialised) return;
    // TODO: integrate flutter_local_notifications and request permissions.
    AppLogger.instance.i('NotificationService initialised (stub)');
    _initialised = true;
  }

  /// Shows a simple local notification with [title] and [body].
  Future<void> show({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    if (!_initialised) await initialise();
    AppLogger.instance.d(
      'NotificationService.show: id=$id title="$title" body="$body"',
    );
    // TODO: forward to flutter_local_notifications.
  }

  /// Cancels the notification with [id].
  Future<void> cancel(int id) async {
    AppLogger.instance.d('NotificationService.cancel: id=$id');
  }

  /// Cancels all scheduled notifications.
  Future<void> cancelAll() async {
    AppLogger.instance.d('NotificationService.cancelAll');
  }
}

/// Riverpod provider for [NotificationService].
final notificationServiceProvider = Provider<NotificationService>(
  (_) => NotificationService(),
);
