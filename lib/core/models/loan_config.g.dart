// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loan_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoanConfig _$LoanConfigFromJson(Map<String, dynamic> json) => _LoanConfig(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  vehicleName: json['vehicle_name'] as String,
  principal: const SafeDoubleConverter().fromJson(json['principal']),
  termMonths: (json['term_months'] as num).toInt(),
  prepaymentFeeRules: (json['prepayment_fee_rules'] as List<dynamic>)
      .map((e) => PrepaymentFeeRule.fromJson(e as Map<String, dynamic>))
      .toList(),
  startDate: const DateOnlyConverter().fromJson(json['start_date'] as String),
  monthlyMaintenance: const SafeDoubleConverter().fromJson(
    json['monthly_maintenance'],
  ),
  bodyInsuranceMonthly: const SafeDoubleConverter().fromJson(
    json['body_insurance_monthly'],
  ),
  bodyInsuranceStartMonth: (json['body_insurance_start_month'] as num).toInt(),
  taxRate: const SafeDoubleConverter().fromJson(json['tax_rate']),
  savingsInterestRate: json['savings_interest_rate'] == null
      ? 5.0
      : const SafeDoubleConverter().fromJson(json['savings_interest_rate']),
  initialSavings: json['initial_savings'] == null
      ? 0.0
      : const SafeDoubleConverter().fromJson(json['initial_savings']),
  expectedMonthlyNetIncome: json['expected_monthly_net_income'] == null
      ? 22000000.0
      : const SafeDoubleConverter().fromJson(
          json['expected_monthly_net_income'],
        ),
  recurringCosts:
      (json['recurring_costs'] as List<dynamic>?)
          ?.map((e) => RecurringCostItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  freeChargingPrograms:
      (json['free_charging_programs'] as List<dynamic>?)
          ?.map((e) => FreeChargingProgram.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$LoanConfigToJson(
  _LoanConfig instance,
) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'vehicle_name': instance.vehicleName,
  'principal': const SafeDoubleConverter().toJson(instance.principal),
  'term_months': instance.termMonths,
  'prepayment_fee_rules': instance.prepaymentFeeRules
      .map((e) => e.toJson())
      .toList(),
  'start_date': const DateOnlyConverter().toJson(instance.startDate),
  'monthly_maintenance': const SafeDoubleConverter().toJson(
    instance.monthlyMaintenance,
  ),
  'body_insurance_monthly': const SafeDoubleConverter().toJson(
    instance.bodyInsuranceMonthly,
  ),
  'body_insurance_start_month': instance.bodyInsuranceStartMonth,
  'tax_rate': const SafeDoubleConverter().toJson(instance.taxRate),
  'savings_interest_rate': const SafeDoubleConverter().toJson(
    instance.savingsInterestRate,
  ),
  'initial_savings': const SafeDoubleConverter().toJson(
    instance.initialSavings,
  ),
  'expected_monthly_net_income': const SafeDoubleConverter().toJson(
    instance.expectedMonthlyNetIncome,
  ),
  'recurring_costs': instance.recurringCosts.map((e) => e.toJson()).toList(),
  'free_charging_programs': instance.freeChargingPrograms
      .map((e) => e.toJson())
      .toList(),
};
