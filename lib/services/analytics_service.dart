// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/utils/logger.dart';
import 'performance_service.dart';

/// Local-only analytics service.
///
/// All events are stored in memory and optionally written to the local
/// SQLite database. **No data is ever sent to an external server.**
class AnalyticsService {
  final Map<String, int> _eventCounts = {};
  final PerformanceService _performance;

  AnalyticsService(this._performance);

  /// Records a named UI or domain event.
  void trackEvent(String name, {Map<String, dynamic>? properties}) {
    _eventCounts[name] = (_eventCounts[name] ?? 0) + 1;
    AppLogger.instance.d('Analytics event: $name $properties');
  }

  /// Records an inference latency sample.
  void trackLatency(String operation, int latencyMs) {
    _performance.recordLatency(operation, latencyMs);
    trackEvent('latency_recorded', properties: {
      'operation': operation,
      'ms': latencyMs,
    });
  }

  /// Returns a snapshot of all recorded event counts.
  Map<String, int> get eventCounts => Map.unmodifiable(_eventCounts);

  /// Clears all recorded analytics data.
  void clear() => _eventCounts.clear();
}

/// Riverpod provider for [AnalyticsService].
final analyticsServiceProvider = Provider<AnalyticsService>(
  (ref) => AnalyticsService(ref.watch(performanceServiceProvider)),
);
