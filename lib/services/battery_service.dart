// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/app_constants.dart';
import '../core/utils/logger.dart';

/// Monitors device battery level and enforces the
/// [PerformanceConstants.maxBatteryDrainPerHour] budget.
///
/// In production, replace the stub implementation with calls to the
/// `battery_plus` package (or equivalent platform channel).
class BatteryService {
  double? _lastLevel;
  DateTime? _lastCheckTime;

  /// Returns the current battery level as a percentage [0, 100].
  ///
  /// Returns `null` when the battery state cannot be determined.
  Future<double?> getBatteryLevel() async {
    // Stub: always return 80 % to allow UI to function without real hardware.
    return 80.0;
  }

  /// Estimates the battery drain rate in percent per hour.
  ///
  /// Returns `null` if not enough data points are available yet.
  Future<double?> estimateDrainRatePerHour() async {
    final current = await getBatteryLevel();
    final now = DateTime.now();

    if (_lastLevel == null || _lastCheckTime == null || current == null) {
      _lastLevel = current;
      _lastCheckTime = now;
      return null;
    }

    final elapsedHours =
        now.difference(_lastCheckTime!).inMilliseconds / 3600000;
    if (elapsedHours < 0.001) return null; // Too little time elapsed.

    final drain = (_lastLevel! - current) / elapsedHours;
    _lastLevel = current;
    _lastCheckTime = now;
    return drain;
  }

  /// Returns `true` if the estimated drain rate exceeds the configured budget.
  Future<bool> isBudgetExceeded() async {
    final rate = await estimateDrainRatePerHour();
    if (rate == null) return false;
    final exceeded = rate > PerformanceConstants.maxBatteryDrainPerHour;
    if (exceeded) {
      AppLogger.instance.w(
        'Battery drain budget exceeded: ${rate.toStringAsFixed(1)} %/hr '
        '(limit ${PerformanceConstants.maxBatteryDrainPerHour} %/hr)',
      );
    }
    return exceeded;
  }
}

/// Riverpod provider for [BatteryService].
final batteryServiceProvider = Provider<BatteryService>(
  (_) => BatteryService(),
);
