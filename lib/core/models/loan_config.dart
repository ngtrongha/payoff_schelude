import 'package:freezed_annotation/freezed_annotation.dart';

import '../constants/default_seed_constants.dart';
import 'free_charging_program.dart';
import 'json_converters.dart';
import 'prepayment_fee_rule.dart';
import 'recurring_cost_item.dart';

part 'loan_config.freezed.dart';
part 'loan_config.g.dart';

/// Vehicle loan configuration, operating costs, and initial lump-sum savings balance.
@freezed
abstract class LoanConfig with _$LoanConfig {
  const LoanConfig._();

  const factory LoanConfig({
    required String id,
    required String userId,
    required String vehicleName,
    @SafeDoubleConverter() required double principal,
    required int termMonths,
    required List<PrepaymentFeeRule> prepaymentFeeRules,
    @DateOnlyConverter() required DateTime startDate,
    @SafeDoubleConverter() required double monthlyMaintenance,
    @SafeDoubleConverter() required double bodyInsuranceMonthly,
    required int bodyInsuranceStartMonth,
    @SafeDoubleConverter() required double taxRate,
    @SafeDoubleConverter() @Default(5.0) double savingsInterestRate,
    @SafeDoubleConverter() @Default(0.0) double initialSavings,
    @SafeDoubleConverter()
    @Default(22000000.0)
    double expectedMonthlyNetIncome,
    @Default([]) List<RecurringCostItem> recurringCosts,
    @Default([]) List<FreeChargingProgram> freeChargingPrograms,
  }) = _LoanConfig;

  factory LoanConfig.fromJson(Map<String, dynamic> json) =>
      _$LoanConfigFromJson(json);

  factory LoanConfig.defaultVinFastLimoGreen({
    required DateTime startDate,
    String id = 'default-loan',
    String userId = 'local-user',
  }) {
    final normalizedStart = DateTime(startDate.year, startDate.month);
    return LoanConfig(
      id: id,
      userId: userId,
      vehicleName: DefaultSeedConstants.vehicleName,
      principal: DefaultSeedConstants.principal,
      termMonths: DefaultSeedConstants.termMonths,
      prepaymentFeeRules: PrepaymentFeeRule.defaultVpBankRules(),
      startDate: normalizedStart,
      monthlyMaintenance: DefaultSeedConstants.monthlyMaintenance,
      bodyInsuranceMonthly: DefaultSeedConstants.bodyInsuranceMonthly,
      bodyInsuranceStartMonth: DefaultSeedConstants.bodyInsuranceStartMonth,
      taxRate: DefaultSeedConstants.taxRatePercent,
      savingsInterestRate: DefaultSeedConstants.savingsInterestRatePercent,
      initialSavings: DefaultSeedConstants.initialSavings,
      expectedMonthlyNetIncome:
          DefaultSeedConstants.defaultExpectedMonthlyNetIncome,
    );
  }
}
