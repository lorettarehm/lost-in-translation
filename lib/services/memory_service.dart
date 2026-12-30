// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/app_constants.dart';
import '../core/utils/logger.dart';

/// Monitors device memory usage and enforces the
/// [PerformanceConstants.maxPeakRamMb] budget.
///
/// In production, integrate with platform channels or `system_info2`
/// to get real RSS / heap figures.
class MemoryService {
  int _peakUsageMb = 0;

  /// Returns the estimated current memory usage in megabytes.
  ///
  /// Stub: always returns 512 MB to allow UI to function without real telemetry.
  Future<int> getCurrentUsageMb() async => 512;

  /// Updates and returns the peak memory usage observed so far.
  Future<int> getPeakUsageMb() async {
    final current = await getCurrentUsageMb();
    if (current > _peakUsageMb) _peakUsageMb = current;
    return _peakUsageMb;
  }

  /// Resets the tracked peak usage counter.
  void resetPeak() => _peakUsageMb = 0;

  /// Returns `true` if peak usage exceeds [PerformanceConstants.maxPeakRamMb].
  Future<bool> isBudgetExceeded() async {
    final peak = await getPeakUsageMb();
    final exceeded = peak > PerformanceConstants.maxPeakRamMb;
    if (exceeded) {
      AppLogger.instance.w(
        'Memory budget exceeded: ${peak}MB '
        '(limit ${PerformanceConstants.maxPeakRamMb}MB)',
      );
    }
    return exceeded;
  }
}

/// Riverpod provider for [MemoryService].
final memoryServiceProvider = Provider<MemoryService>(
  (_) => MemoryService(),
);
