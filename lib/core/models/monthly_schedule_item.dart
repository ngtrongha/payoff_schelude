import 'package:freezed_annotation/freezed_annotation.dart';

part 'monthly_schedule_item.freezed.dart';

/// Detailed monthly breakdown row in the payoff amortization schedule.
@freezed
abstract class MonthlyScheduleItem with _$MonthlyScheduleItem {
  const factory MonthlyScheduleItem({
    required int monthIndex,
    required String monthKey,
    required DateTime date,
    required bool isActual,
    required double appliedAnnualRate,
    required double principalPayment,
    required double interestPayment,
    required double cardInstallmentPayment,
    required double cardConversionFeePayment,
    required double maintenanceCost,
    required double bodyInsuranceCost,
    @Default(0.0) double extraRecurringCost,
    required double totalRequiredPayment,
    required double grossIncome,
    required double taxAmount,
    required double operatingExpenses,
    required double cashIn,
    required double monthlySurplus,
    required double directSavingsDelta,
    required double savingsInterestEarned,
    required double totalMonthlySavingsAdded,
    required double lumpSumFundBalance,
    required double remainingDebt,
    required double prepaymentFeeRate,
    required double payoffAmountNeeded,
    required bool isPayoffMonth,
  }) = _MonthlyScheduleItem;
}
