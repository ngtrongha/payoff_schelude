// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monthly_snapshot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MonthlySnapshot _$MonthlySnapshotFromJson(
  Map<String, dynamic> json,
) => _MonthlySnapshot(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  monthKey: json['month_key'] as String,
  actualCashIn: const SafeDoubleConverter().fromJson(json['actual_cash_in']),
  actualObligation: const SafeDoubleConverter().fromJson(
    json['actual_obligation'],
  ),
  monthlySurplus: const SafeDoubleConverter().fromJson(json['monthly_surplus']),
  actualSavingsBalance: const SafeDoubleConverter().fromJson(
    json['actual_savings_balance'],
  ),
  remainingDebt: const SafeDoubleConverter().fromJson(json['remaining_debt']),
);

Map<String, dynamic> _$MonthlySnapshotToJson(
  _MonthlySnapshot instance,
) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'month_key': instance.monthKey,
  'actual_cash_in': const SafeDoubleConverter().toJson(instance.actualCashIn),
  'actual_obligation': const SafeDoubleConverter().toJson(
    instance.actualObligation,
  ),
  'monthly_surplus': const SafeDoubleConverter().toJson(
    instance.monthlySurplus,
  ),
  'actual_savings_balance': const SafeDoubleConverter().toJson(
    instance.actualSavingsBalance,
  ),
  'remaining_debt': const SafeDoubleConverter().toJson(instance.remainingDebt),
};
