import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/recurring_cost_item.dart';

part 'loan_setup_state.freezed.dart';

@freezed
abstract class RateMilestoneDraft with _$RateMilestoneDraft {
  const factory RateMilestoneDraft({
    required int effectiveMonth,
    required double annualRate,
    @Default('') String note,
  }) = _RateMilestoneDraft;
}

@freezed
abstract class LoanSetupState with _$LoanSetupState {
  const factory LoanSetupState({
    @Default(0) int currentStep,
    @Default('') String vehicleName,
    @Default(0.0) double principal,
    @Default(0) int termMonths,
    required DateTime startDate,
    @Default(0.0) double initialSavings,
    @Default(0.0) double expectedMonthlyNetIncome,
    @Default([]) List<RateMilestoneDraft> interestRates,
    @Default(0.0) double savingsInterestRate,
    @Default(0.0) double feeYear1,
    @Default(0.0) double feeYear2,
    @Default(0.0) double feeYear3,
    @Default(0.0) double feeYear4Plus,
    @Default(0.0) double taxRate,
    @Default(0.0) double monthlyMaintenance,
    @Default(CostFrequency.monthly) CostFrequency maintenanceFrequency,
    @Default(0.0) double bodyInsuranceMonthly,
    @Default(CostFrequency.yearly) CostFrequency bodyInsuranceFrequency,
    @Default(25) int bodyInsuranceStartMonth,
    @Default([]) List<RecurringCostItem> recurringCosts,
    @Default(false) bool hasCardInstallment,
    @Default('') String cardName,
    @Default(0.0) double cardTotalAmount,
    @Default(12) int cardTermMonths,
    @Default(0.0) double cardConversionFee,
    required DateTime cardStartDate,
    @Default(false) bool isSubmitting,
    @Default(false) bool completed,
    String? errorMessage,
  }) = _LoanSetupState;
}
