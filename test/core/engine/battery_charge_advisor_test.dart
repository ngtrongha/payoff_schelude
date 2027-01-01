import 'package:car_payoff_tracker/core/engine/battery_charge_advisor.dart';
import 'package:car_payoff_tracker/core/models/charging_log.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const advisor = BatteryChargeAdvisor();
  final today = DateTime(2026, 12, 30);

  ChargingLog log({
    required String id,
    required int daysAgo,
    required int start,
    required int end,
    ChargeType type = ChargeType.dc,
    DateTime? createdAt,
  }) {
    final date = today.subtract(Duration(days: daysAgo));
    return ChargingLog(
      id: id,
      userId: 'u1',
      date: date,
      startPercent: start,
      endPercent: end,
      chargeType: type,
      createdAt: createdAt ?? date,
    );
  }

  group('BatteryChargeAdvisor', () {
    test('returns 85% safe baseline with null careScore when history is empty',
        () {
      final advice = advisor.recommend(const [], asOfDate: today);
      expect(advice.recommendedTargetPercent, 85);
      expect(advice.recommendedMinPercent, 25);
      expect(advice.careScore, isNull);
      expect(advice.status, BatteryAdviceStatus.optimal);
      expect(advice.lastSession, isNull);
    });

    test('recommends 90% when weekly frequency is low and AC dominates', () {
      final logs = [
        log(id: '1', daysAgo: 0, start: 25, end: 80, type: ChargeType.ac),
        log(id: '2', daysAgo: 5, start: 28, end: 75, type: ChargeType.ac),
        log(id: '3', daysAgo: 9, start: 20, end: 100, type: ChargeType.ac),
      ];
      final advice = advisor.recommend(logs, asOfDate: today);
      expect(advice.recommendedTargetPercent, 90);
      expect(advice.preferredChargeType, isNull);
      expect(advice.weeklyChargeCount, 2);
      expect(advice.monthlyChargeCount, 3);
    });

    test('recommends 85% for moderate weekly frequency with balanced AC/DC', () {
      final logs = [
        log(id: '1', daysAgo: 0, start: 22, end: 80, type: ChargeType.ac),
        log(id: '2', daysAgo: 2, start: 25, end: 82, type: ChargeType.dc),
        log(id: '3', daysAgo: 4, start: 20, end: 100, type: ChargeType.ac),
        log(id: '4', daysAgo: 6, start: 25, end: 80, type: ChargeType.dc),
      ];
      final advice = advisor.recommend(logs, asOfDate: today);
      expect(advice.recommendedTargetPercent, 85);
      expect(advice.preferredChargeType, isNull);
      expect(advice.status, BatteryAdviceStatus.optimal);
    });

    test('drops to 75% and prefers AC under heavy weekly DC usage', () {
      final logs = [
        log(id: '1', daysAgo: 0, start: 20, end: 85, type: ChargeType.dc),
        log(id: '2', daysAgo: 1, start: 20, end: 85, type: ChargeType.dc),
        log(id: '3', daysAgo: 2, start: 22, end: 85, type: ChargeType.dc),
        log(id: '4', daysAgo: 3, start: 20, end: 85, type: ChargeType.dc),
        log(id: '5', daysAgo: 4, start: 20, end: 85, type: ChargeType.dc),
        log(id: '6', daysAgo: 5, start: 20, end: 100, type: ChargeType.ac),
        log(id: '7', daysAgo: 6, start: 20, end: 80, type: ChargeType.dc),
      ];
      final advice = advisor.recommend(logs, asOfDate: today);
      expect(advice.recommendedTargetPercent, 75);
      expect(advice.preferredChargeType, ChargeType.ac);
      expect(advice.recommendedMinPercent, 25);
      expect(advice.status, BatteryAdviceStatus.caution);
    });

    test('drops to 70% right after 100% charge during heavy usage week', () {
      final logs = [
        log(id: '1', daysAgo: 0, start: 20, end: 100, type: ChargeType.dc),
        log(id: '2', daysAgo: 1, start: 20, end: 90, type: ChargeType.dc),
        log(id: '3', daysAgo: 2, start: 20, end: 85, type: ChargeType.dc),
        log(id: '4', daysAgo: 3, start: 22, end: 85, type: ChargeType.dc),
        log(id: '5', daysAgo: 4, start: 20, end: 85, type: ChargeType.dc),
        log(id: '6', daysAgo: 5, start: 20, end: 85, type: ChargeType.dc),
        log(id: '7', daysAgo: 6, start: 20, end: 85, type: ChargeType.dc),
      ];
      final advice = advisor.recommend(logs, asOfDate: today);
      expect(advice.recommendedTargetPercent, 70);
      expect(advice.preferredChargeType, ChargeType.ac);
      expect(advice.status, BatteryAdviceStatus.caution);
    });

    test('recommends 100% AC balancing when >= 10 days since last full charge',
        () {
      final logs = [
        log(id: '1', daysAgo: 1, start: 25, end: 80, type: ChargeType.dc),
        log(id: '2', daysAgo: 5, start: 25, end: 80, type: ChargeType.ac),
        log(id: '3', daysAgo: 11, start: 20, end: 100, type: ChargeType.ac),
      ];
      final advice = advisor.recommend(logs, asOfDate: today);
      expect(advice.recommendedTargetPercent, 100);
      expect(advice.preferredChargeType, ChargeType.ac);
      expect(advice.status, BatteryAdviceStatus.balanceNeeded);
      expect(advice.daysSinceLastFull, 11);
      expect(advice.sessionsSinceLastFull, 2);
    });

    test('recommends 100% AC balancing after >= 8 partial sessions', () {
      final logs = [
        for (var i = 0; i < 8; i++)
          log(
            id: 's$i',
            daysAgo: i ~/ 2,
            start: 30,
            end: 80,
            type: ChargeType.ac,
            createdAt: today.subtract(Duration(hours: i * 10)),
          ),
      ];
      final advice = advisor.recommend(logs, asOfDate: today);
      expect(advice.recommendedTargetPercent, 100);
      expect(advice.preferredChargeType, ChargeType.ac);
      expect(advice.status, BatteryAdviceStatus.balanceNeeded);
      expect(advice.sessionsSinceLastFull, 8);
    });

    test('bumps min floor to 25% and lowers careScore on deep discharges', () {
      final logs = [
        log(id: '1', daysAgo: 1, start: 10, end: 90, type: ChargeType.dc),
        log(id: '2', daysAgo: 3, start: 12, end: 92, type: ChargeType.dc),
        log(id: '3', daysAgo: 5, start: 14, end: 100, type: ChargeType.dc),
        log(id: '4', daysAgo: 7, start: 11, end: 85, type: ChargeType.dc),
      ];
      final advice = advisor.recommend(logs, asOfDate: today);
      expect(advice.recommendedMinPercent, 25);
      expect(advice.careScore, isNotNull);
      expect(advice.careScore!, lessThan(70));
    });
  });
}
