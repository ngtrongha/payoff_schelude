import 'dart:math' as math;

import '../models/charging_log.dart';
import '../models/free_charging_program.dart';

enum FreeChargingProgramState {
  activeNow,
  upcoming,
  quotaExhausted,
  expired,
  disabled,
}

class ProgramEvaluation {
  const ProgramEvaluation({
    required this.program,
    required this.state,
    this.activeSlot,
    this.activeWindowEndsAt,
    this.timeRemainingInWindow,
    this.nextSlot,
    this.nextWindowStartsAt,
    this.timeUntilNextWindow,
    this.daysUntilExpiry,
    this.usedFreeSessionsThisMonth = 0,
    this.remainingFreeSessionsThisMonth,
  });

  final FreeChargingProgram program;
  final FreeChargingProgramState state;
  final FreeChargingTimeSlot? activeSlot;
  final DateTime? activeWindowEndsAt;
  final Duration? timeRemainingInWindow;
  final FreeChargingTimeSlot? nextSlot;
  final DateTime? nextWindowStartsAt;
  final Duration? timeUntilNextWindow;
  final int? daysUntilExpiry;
  final int usedFreeSessionsThisMonth;
  final int? remainingFreeSessionsThisMonth;
}

class FreeChargingOverview {
  const FreeChargingOverview({
    this.evaluations = const [],
    this.activeNow,
    this.nextUpcoming,
  });

  final List<ProgramEvaluation> evaluations;
  final ProgramEvaluation? activeNow;
  final ProgramEvaluation? nextUpcoming;

  bool get hasAnyProgram => evaluations.isNotEmpty;
  bool get isFreeNow => activeNow != null;
}

/// Pure Dart evaluator determining active/upcoming free charging windows,
/// overnight rollovers, expiration dates, and monthly free session quotas.
class FreeChargingEvaluator {
  const FreeChargingEvaluator();

  FreeChargingOverview evaluate(
    List<FreeChargingProgram> programs, {
    List<ChargingLog> chargingLogs = const [],
    DateTime? now,
  }) {
    if (programs.isEmpty) {
      return const FreeChargingOverview();
    }

    final effectiveNow = now ?? DateTime.now();
    final today = _dateOnly(effectiveNow);
    final yesterday = today.subtract(const Duration(days: 1));
    final nowMinutes = effectiveNow.hour * 60 + effectiveNow.minute;

    final evaluations = programs.map((program) {
      final used = chargingLogs.where((log) {
        if (log.cost > 0) return false;
        if (log.date.year != effectiveNow.year ||
            log.date.month != effectiveNow.month) {
          return false;
        }
        return switch (program.chargerScope) {
          FreeChargeScope.all => true,
          FreeChargeScope.ac => log.chargeType == ChargeType.ac,
          FreeChargeScope.dc => log.chargeType == ChargeType.dc,
        };
      }).length;

      final limit = program.monthlyFreeSessionLimit;
      final remainingQuota =
          (limit != null && limit > 0) ? math.max(0, limit - used) : null;

      final expiryDate =
          program.expiresAt == null ? null : _dateOnly(program.expiresAt!);
      final daysUntilExpiry = expiryDate?.difference(today).inDays;

      if (!program.isEnabled) {
        return ProgramEvaluation(
          program: program,
          state: FreeChargingProgramState.disabled,
          daysUntilExpiry: daysUntilExpiry,
          usedFreeSessionsThisMonth: used,
          remainingFreeSessionsThisMonth: remainingQuota,
        );
      }

      if (daysUntilExpiry != null && daysUntilExpiry < 0) {
        return ProgramEvaluation(
          program: program,
          state: FreeChargingProgramState.expired,
          daysUntilExpiry: daysUntilExpiry,
          usedFreeSessionsThisMonth: used,
          remainingFreeSessionsThisMonth: remainingQuota,
        );
      }

      if (remainingQuota != null && remainingQuota <= 0) {
        return ProgramEvaluation(
          program: program,
          state: FreeChargingProgramState.quotaExhausted,
          daysUntilExpiry: daysUntilExpiry,
          usedFreeSessionsThisMonth: used,
          remainingFreeSessionsThisMonth: remainingQuota,
        );
      }

      if (program.timeSlots.isEmpty || program.daysOfWeek.isEmpty) {
        return ProgramEvaluation(
          program: program,
          state: FreeChargingProgramState.disabled,
          daysUntilExpiry: daysUntilExpiry,
          usedFreeSessionsThisMonth: used,
          remainingFreeSessionsThisMonth: remainingQuota,
        );
      }

      // Check active window right now (picking the slot ending latest).
      FreeChargingTimeSlot? bestActiveSlot;
      DateTime? bestActiveEnd;
      for (final slot in program.timeSlots) {
        DateTime? candidateEnd;
        if (slot.isAllDay) {
          if (program.daysOfWeek.contains(today.weekday)) {
            candidateEnd = today.add(const Duration(days: 1));
          }
        } else if (!slot.crossesMidnight) {
          if (program.daysOfWeek.contains(today.weekday) &&
              nowMinutes >= slot.startMinutes &&
              nowMinutes < slot.endMinutes) {
            candidateEnd = today.add(Duration(minutes: slot.endMinutes));
          }
        } else {
          // Overnight window (e.g. 22:00–06:00).
          if (program.daysOfWeek.contains(today.weekday) &&
              nowMinutes >= slot.startMinutes) {
            candidateEnd = today.add(
              Duration(days: 1, minutes: slot.endMinutes),
            );
          } else if (program.daysOfWeek.contains(yesterday.weekday) &&
              nowMinutes < slot.endMinutes) {
            // Early-morning tail carried over from yesterday's eligible day.
            candidateEnd = today.add(Duration(minutes: slot.endMinutes));
          }
        }

        if (candidateEnd != null &&
            (bestActiveEnd == null || candidateEnd.isAfter(bestActiveEnd))) {
          bestActiveSlot = slot;
          bestActiveEnd = candidateEnd;
        }
      }

      if (bestActiveSlot != null && bestActiveEnd != null) {
        return ProgramEvaluation(
          program: program,
          state: FreeChargingProgramState.activeNow,
          activeSlot: bestActiveSlot,
          activeWindowEndsAt: bestActiveEnd,
          timeRemainingInWindow: bestActiveEnd.difference(effectiveNow),
          daysUntilExpiry: daysUntilExpiry,
          usedFreeSessionsThisMonth: used,
          remainingFreeSessionsThisMonth: remainingQuota,
        );
      }

      // Otherwise find earliest upcoming window within the next 7 days.
      FreeChargingTimeSlot? bestNextSlot;
      DateTime? bestNextStart;
      for (var dayOffset = 0; dayOffset <= 7; dayOffset++) {
        final candidateDay = today.add(Duration(days: dayOffset));
        if (expiryDate != null && candidateDay.isAfter(expiryDate)) {
          break;
        }
        if (!program.daysOfWeek.contains(candidateDay.weekday)) {
          continue;
        }
        for (final slot in program.timeSlots) {
          final startDt = candidateDay.add(Duration(minutes: slot.startMinutes));
          if (startDt.isAfter(effectiveNow) &&
              (bestNextStart == null || startDt.isBefore(bestNextStart))) {
            bestNextSlot = slot;
            bestNextStart = startDt;
          }
        }
      }

      if (bestNextSlot != null && bestNextStart != null) {
        return ProgramEvaluation(
          program: program,
          state: FreeChargingProgramState.upcoming,
          nextSlot: bestNextSlot,
          nextWindowStartsAt: bestNextStart,
          timeUntilNextWindow: bestNextStart.difference(effectiveNow),
          daysUntilExpiry: daysUntilExpiry,
          usedFreeSessionsThisMonth: used,
          remainingFreeSessionsThisMonth: remainingQuota,
        );
      }

      return ProgramEvaluation(
        program: program,
        state: FreeChargingProgramState.expired,
        daysUntilExpiry: daysUntilExpiry,
        usedFreeSessionsThisMonth: used,
        remainingFreeSessionsThisMonth: remainingQuota,
      );
    }).toList();

    evaluations.sort((a, b) {
      final rankCmp = _stateRank(a.state).compareTo(_stateRank(b.state));
      if (rankCmp != 0) return rankCmp;
      if (a.state == FreeChargingProgramState.upcoming &&
          a.nextWindowStartsAt != null &&
          b.nextWindowStartsAt != null) {
        return a.nextWindowStartsAt!.compareTo(b.nextWindowStartsAt!);
      }
      if (a.state == FreeChargingProgramState.activeNow &&
          a.activeWindowEndsAt != null &&
          b.activeWindowEndsAt != null) {
        return b.activeWindowEndsAt!.compareTo(a.activeWindowEndsAt!);
      }
      return 0;
    });

    final activeNow = evaluations
        .where((e) => e.state == FreeChargingProgramState.activeNow)
        .firstOrNull;
    final nextUpcoming = evaluations
        .where((e) => e.state == FreeChargingProgramState.upcoming)
        .firstOrNull;

    return FreeChargingOverview(
      evaluations: evaluations,
      activeNow: activeNow,
      nextUpcoming: nextUpcoming,
    );
  }

  static int _stateRank(FreeChargingProgramState state) => switch (state) {
    FreeChargingProgramState.activeNow => 0,
    FreeChargingProgramState.upcoming => 1,
    FreeChargingProgramState.quotaExhausted => 2,
    FreeChargingProgramState.disabled => 3,
    FreeChargingProgramState.expired => 4,
  };

  static DateTime _dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  static String formatDaysOfWeek(List<int> days) {
    final sorted = days.toSet().toList()..sort();
    if (sorted.isEmpty) return 'Chưa chọn thứ';
    if (sorted.length == 7) return 'Hằng ngày';
    if (sorted.length == 5 &&
        sorted[0] == 1 &&
        sorted[1] == 2 &&
        sorted[2] == 3 &&
        sorted[3] == 4 &&
        sorted[4] == 5) {
      return 'T2–T6';
    }
    if (sorted.length == 2 && sorted[0] == 6 && sorted[1] == 7) {
      return 'T7–CN';
    }
    return sorted.map(weekdayLabel).join(', ');
  }

  static String weekdayLabel(int weekday) => switch (weekday) {
    DateTime.monday => 'T2',
    DateTime.tuesday => 'T3',
    DateTime.wednesday => 'T4',
    DateTime.thursday => 'T5',
    DateTime.friday => 'T6',
    DateTime.saturday => 'T7',
    DateTime.sunday => 'CN',
    _ => 'T$weekday',
  };

  static String formatScopeLabel(FreeChargeScope scope) => switch (scope) {
    FreeChargeScope.all => 'Tất cả trụ',
    FreeChargeScope.ac => 'Chỉ AC',
    FreeChargeScope.dc => 'Chỉ DC',
  };

  static String formatDurationShort(Duration d) {
    final totalMinutes = math.max(1, d.inMinutes);
    if (totalMinutes >= 24 * 60) {
      final days = totalMinutes ~/ (24 * 60);
      final hours = (totalMinutes % (24 * 60)) ~/ 60;
      return hours > 0 ? '$days ngày ${hours}g' : '$days ngày';
    }
    final hours = totalMinutes ~/ 60;
    final mins = totalMinutes % 60;
    if (hours > 0) {
      return mins > 0 ? '${hours}g ${mins}p' : '${hours}g';
    }
    return '$mins phút';
  }

  static String formatDayShort(DateTime date, DateTime referenceNow) {
    final target = _dateOnly(date);
    final today = _dateOnly(referenceNow);
    final diff = target.difference(today).inDays;
    if (diff == 0) return 'Hôm nay';
    if (diff == 1) return 'Ngày mai';
    return weekdayLabel(target.weekday);
  }
}
