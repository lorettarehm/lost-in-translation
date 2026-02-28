// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/app_constants.dart';
import '../core/utils/logger.dart';

/// Tracks and reports latency for key app operations.
class PerformanceService {
  final Map<String, List<int>> _latencyMs = {};

  /// Records the latency for an operation labelled [key].
  void recordLatency(String key, int latencyMs) {
    _latencyMs.putIfAbsent(key, () => []).add(latencyMs);

    if (latencyMs > PerformanceConstants.maxInferenceLatencyMs) {
      AppLogger.instance.w(
        'Latency budget exceeded for "$key": ${latencyMs}ms '
        '(target ${PerformanceConstants.maxInferenceLatencyMs}ms)',
      );
    }
  }

  /// Returns the average latency in ms for [key], or `null` if none recorded.
  double? averageLatency(String key) {
    final samples = _latencyMs[key];
    if (samples == null || samples.isEmpty) return null;
    return samples.reduce((a, b) => a + b) / samples.length;
  }

  /// Returns the p95 latency in ms for [key], or `null` if none recorded.
  int? p95Latency(String key) {
    final samples = _latencyMs[key];
    if (samples == null || samples.isEmpty) return null;
    final sorted = List.of(samples)..sort();
    final idx = (sorted.length * 0.95).ceil() - 1;
    return sorted[idx.clamp(0, sorted.length - 1)];
  }

  /// Returns a summary map of all recorded latency stats.
  Map<String, Map<String, num?>> summary() {
    return {
      for (final key in _latencyMs.keys)
        key: {
          'avg': averageLatency(key),
          'p95': p95Latency(key),
          'count': _latencyMs[key]!.length,
        },
    };
  }

  /// Clears all recorded samples.
  void reset() => _latencyMs.clear();
}

/// Riverpod provider for [PerformanceService].
final performanceServiceProvider = Provider<PerformanceService>(
  (_) => PerformanceService(),
);
