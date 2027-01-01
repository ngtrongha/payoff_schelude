import 'package:car_payoff_tracker/core/engine/free_charging_evaluator.dart';
import 'package:car_payoff_tracker/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const evaluator = FreeChargingEvaluator();

  group('FreeChargingEvaluator', () {
    test('returns empty overview when no programs exist', () {
      final overview = evaluator.evaluate(
        const [],
        now: DateTime(2027, 1, 5, 10, 0),
      );
      expect(overview.hasAnyProgram, isFalse);
      expect(overview.isFreeNow, isFalse);
      expect(overview.activeNow, isNull);
      expect(overview.nextUpcoming, isNull);
    });

    test('handles daytime slot active, upcoming same day, and weekend wrap', () {
      final program = FreeChargingProgram(
        id: 'p-day',
        name: 'Khung trưa',
        timeSlots: const [
          FreeChargingTimeSlot(startMinutes: 11 * 60, endMinutes: 14 * 60),
        ],
        daysOfWeek: const [1, 2, 3, 4, 5],
      );

      // Tuesday 12:30 -> active with 1h30m remaining
      final tueActive = evaluator.evaluate(
        [program],
        now: DateTime(2027, 1, 5, 12, 30),
      );
      expect(tueActive.isFreeNow, isTrue);
      expect(
        tueActive.activeNow!.timeRemainingInWindow,
        const Duration(hours: 1, minutes: 30),
      );

      // Tuesday 09:00 -> upcoming in 2h
      final tueUpcoming = evaluator.evaluate(
        [program],
        now: DateTime(2027, 1, 5, 9, 0),
      );
      expect(tueUpcoming.isFreeNow, isFalse);
      expect(
        tueUpcoming.nextUpcoming!.timeUntilNextWindow,
        const Duration(hours: 2),
      );

      // Saturday 12:00 -> wraps to Monday 11:00
      final satWrap = evaluator.evaluate(
        [program],
        now: DateTime(2027, 1, 9, 12, 0),
      );
      expect(satWrap.isFreeNow, isFalse);
      expect(
        satWrap.nextUpcoming!.nextWindowStartsAt,
        DateTime(2027, 1, 11, 11, 0),
      );
    });

    test('handles overnight slot rollover across midnight accurately', () {
      final overnight = FreeChargingProgram(
        id: 'p-night',
        name: 'V-Green đêm',
        timeSlots: const [
          FreeChargingTimeSlot(startMinutes: 22 * 60, endMinutes: 6 * 60),
        ],
        daysOfWeek: const [1, 2, 3, 4, 5], // Mon–Fri nights
      );

      // Friday 23:00 -> active until Saturday 06:00
      final friNight = evaluator.evaluate(
        [overnight],
        now: DateTime(2027, 1, 8, 23, 0),
      );
      expect(friNight.isFreeNow, isTrue);
      expect(
        friNight.activeNow!.activeWindowEndsAt,
        DateTime(2027, 1, 9, 6, 0),
      );

      // Saturday 02:30 -> still active from Friday night tail
      final satEarly = evaluator.evaluate(
        [overnight],
        now: DateTime(2027, 1, 9, 2, 30),
      );
      expect(satEarly.isFreeNow, isTrue);
      expect(
        satEarly.activeNow!.timeRemainingInWindow,
        const Duration(hours: 3, minutes: 30),
      );

      // Monday 02:30 -> NOT active (Sunday was excluded)
      final monEarly = evaluator.evaluate(
        [overnight],
        now: DateTime(2027, 1, 11, 2, 30),
      );
      expect(monEarly.isFreeNow, isFalse);
      expect(
        monEarly.nextUpcoming!.nextWindowStartsAt,
        DateTime(2027, 1, 11, 22, 0),
      );
    });

    test('handles all-day 24h slot', () {
      const allDaySlot = FreeChargingTimeSlot(startMinutes: 0, endMinutes: 1440);
      expect(allDaySlot.isAllDay, isTrue);
      expect(allDaySlot.crossesMidnight, isFalse);
      expect(allDaySlot.formattedRange, 'Cả ngày (00:00–24:00)');

      final program = FreeChargingProgram(
        id: 'p-all',
        name: 'Miễn phí cả ngày',
        timeSlots: const [allDaySlot],
      );
      final overview = evaluator.evaluate(
        [program],
        now: DateTime(2027, 1, 10, 15, 45),
      );
      expect(overview.isFreeNow, isTrue);
      expect(
        overview.activeNow!.timeRemainingInWindow,
        const Duration(hours: 8, minutes: 15),
      );
    });

    test('respects expiration date boundaries', () {
      final program = FreeChargingProgram(
        id: 'p-exp',
        name: 'Promo Tết',
        timeSlots: const [
          FreeChargingTimeSlot(startMinutes: 0, endMinutes: 1440),
        ],
        expiresAt: DateTime(2027, 1, 10),
      );

      final onLastDay = evaluator.evaluate(
        [program],
        now: DateTime(2027, 1, 10, 12, 0),
      );
      expect(onLastDay.isFreeNow, isTrue);
      expect(onLastDay.activeNow!.daysUntilExpiry, 0);

      final afterExpiry = evaluator.evaluate(
        [program],
        now: DateTime(2027, 1, 11, 0, 5),
      );
      expect(afterExpiry.isFreeNow, isFalse);
      expect(
        afterExpiry.evaluations.single.state,
        FreeChargingProgramState.expired,
      );
    });

    test('counts monthly free sessions by scope and flags quotaExhausted', () {
      final acPromo = FreeChargingProgram(
        id: 'p-ac',
        name: 'AC Free 2 lượt',
        timeSlots: const [
          FreeChargingTimeSlot(startMinutes: 0, endMinutes: 1440),
        ],
        chargerScope: FreeChargeScope.ac,
        monthlyFreeSessionLimit: 2,
      );

      final logs = [
        ChargingLog(
          id: 'c1',
          userId: 'u1',
          date: DateTime(2027, 1, 2),
          startPercent: 20,
          endPercent: 80,
          chargeType: ChargeType.ac,
          cost: 0,
        ),
        // DC free charge should NOT consume AC quota
        ChargingLog(
          id: 'c2',
          userId: 'u1',
          date: DateTime(2027, 1, 3),
          startPercent: 20,
          endPercent: 80,
          chargeType: ChargeType.dc,
          cost: 0,
        ),
        // Paid AC charge should NOT consume free quota
        ChargingLog(
          id: 'c3',
          userId: 'u1',
          date: DateTime(2027, 1, 4),
          startPercent: 20,
          endPercent: 80,
          chargeType: ChargeType.ac,
          cost: 80000,
        ),
        // Prior month free AC charge should NOT consume Jan quota
        ChargingLog(
          id: 'c4',
          userId: 'u1',
          date: DateTime(2026, 12, 31),
          startPercent: 20,
          endPercent: 80,
          chargeType: ChargeType.ac,
          cost: 0,
        ),
      ];

      final withOneLeft = evaluator.evaluate(
        [acPromo],
        chargingLogs: logs,
        now: DateTime(2027, 1, 5, 10, 0),
      );
      expect(withOneLeft.isFreeNow, isTrue);
      expect(withOneLeft.activeNow!.usedFreeSessionsThisMonth, 1);
      expect(withOneLeft.activeNow!.remainingFreeSessionsThisMonth, 1);

      final exhausted = evaluator.evaluate(
        [acPromo],
        chargingLogs: [
          ...logs,
          ChargingLog(
            id: 'c5',
            userId: 'u1',
            date: DateTime(2027, 1, 5),
            startPercent: 30,
            endPercent: 90,
            chargeType: ChargeType.ac,
            cost: 0,
          ),
        ],
        now: DateTime(2027, 1, 5, 11, 0),
      );
      expect(exhausted.isFreeNow, isFalse);
      expect(
        exhausted.evaluations.single.state,
        FreeChargingProgramState.quotaExhausted,
      );
      expect(exhausted.evaluations.single.remainingFreeSessionsThisMonth, 0);
    });

    test('prioritizes activeNow over upcoming and serializes snake_case JSON',
        () {
      final upcoming = FreeChargingProgram(
        id: 'p1',
        name: 'Tối',
        timeSlots: const [
          FreeChargingTimeSlot(startMinutes: 20 * 60, endMinutes: 23 * 60),
        ],
      );
      final active = FreeChargingProgram(
        id: 'p2',
        name: 'Trưa',
        timeSlots: const [
          FreeChargingTimeSlot(startMinutes: 11 * 60, endMinutes: 14 * 60),
        ],
      );

      final overview = evaluator.evaluate(
        [upcoming, active],
        now: DateTime(2027, 1, 5, 12, 0),
      );
      expect(overview.activeNow?.program.id, 'p2');
      expect(overview.nextUpcoming?.program.id, 'p1');

      expect(FreeChargingEvaluator.formatDaysOfWeek([1, 2, 3, 4, 5, 6, 7]), 'Hằng ngày');
      expect(FreeChargingEvaluator.formatDaysOfWeek([1, 2, 3, 4, 5]), 'T2–T6');
      expect(FreeChargingEvaluator.formatDaysOfWeek([6, 7]), 'T7–CN');
      expect(FreeChargingEvaluator.formatDaysOfWeek([1, 3, 7]), 'T2, T4, CN');
      expect(FreeChargingEvaluator.formatDurationShort(const Duration(hours: 3, minutes: 25)), '3g 25p');
      expect(FreeChargingEvaluator.formatDurationShort(const Duration(days: 2, hours: 3)), '2 ngày 3g');
      expect(FreeChargingEvaluator.formatDurationShort(const Duration(minutes: 15)), '15 phút');

      final loan = LoanConfig.defaultVinFastLimoGreen(
        startDate: DateTime(2027, 1, 1),
      ).copyWith(
        freeChargingPrograms: [
          FreeChargingProgram(
            id: 'f1',
            name: 'V-Green đêm',
            timeSlots: const [
              FreeChargingTimeSlot(startMinutes: 22 * 60, endMinutes: 6 * 60),
            ],
            daysOfWeek: const [1, 2, 3, 4, 5],
            expiresAt: DateTime(2027, 6, 30),
            chargerScope: FreeChargeScope.dc,
            monthlyFreeSessionLimit: 10,
            note: 'Trạm công cộng',
          ),
        ],
      );

      final json = loan.toJson();
      expect(json['free_charging_programs'], isA<List<dynamic>>());
      final first = json['free_charging_programs'][0] as Map<String, dynamic>;
      expect(first['time_slots'], isA<List<dynamic>>());
      expect(first['days_of_week'], [1, 2, 3, 4, 5]);
      expect(first['expires_at'], '2027-06-30');
      expect(first['charger_scope'], 'dc');
      expect(first['monthly_free_session_limit'], 10);
      expect(LoanConfig.fromJson(json), loan);
    });
  });
}
