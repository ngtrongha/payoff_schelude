import 'package:freezed_annotation/freezed_annotation.dart';

import 'monthly_schedule_item.dart';

part 'payoff_projection.freezed.dart';

/// Output projection returned by [PayoffCalculator].
@freezed
abstract class PayoffProjection with _$PayoffProjection {
  const factory PayoffProjection({
    required int estimatedPayoffMonth,
    required DateTime estimatedPayoffDate,
    required int baselinePayoffMonth,
    required int monthsSavedOrDelayed,
    required int monthsSavedVsTerm,
    required int currentMonthIndex,
    required double currentSavingsBalance,
    required double currentPayoffTarget,
    required double remainingNeededForPayoff,
    required double progressPercent,
    required double currentMonthCashIn,
    required double currentMonthObligation,
    required double currentMonthExpectedSurplus,
    required double totalInterestPaid,
    required double finalLumpSumAmount,
    required double projectedMonthlyNetIncomeUsed,
    required List<MonthlyScheduleItem> monthlySchedule,
  }) = _PayoffProjection;
}
