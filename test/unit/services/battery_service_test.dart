// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';

import 'package:human_communication_app/services/battery_service.dart';
import 'package:human_communication_app/core/constants/app_constants.dart';

void main() {
  late BatteryService service;

  setUp(() => service = BatteryService());

  group('BatteryService', () {
    test('getBatteryLevel returns value in [0, 100]', () async {
      final level = await service.getBatteryLevel();
      expect(level, isNotNull);
      expect(level!, inInclusiveRange(0, 100));
    });

    test('estimateDrainRatePerHour returns null on first call', () async {
      final rate = await service.estimateDrainRatePerHour();
      // First call has no baseline; should return null.
      expect(rate, isNull);
    });

    test('isBudgetExceeded returns false when rate is within budget', () async {
      // With stub returning 80% always, drain rate is effectively 0.
      // Call twice to establish a baseline.
      await service.estimateDrainRatePerHour();
      await Future<void>.delayed(const Duration(milliseconds: 10));
      final exceeded = await service.isBudgetExceeded();
      expect(exceeded, isFalse);
    });

    test('budget constant is 5 percent per hour', () {
      expect(PerformanceConstants.maxBatteryDrainPerHour, 5.0);
    });
  });
}
