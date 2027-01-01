// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_cost_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecurringCostItem _$RecurringCostItemFromJson(Map<String, dynamic> json) =>
    _RecurringCostItem(
      id: json['id'] as String,
      name: json['name'] as String,
      amount: const SafeDoubleConverter().fromJson(json['amount']),
      frequency:
          $enumDecodeNullable(_$CostFrequencyEnumMap, json['frequency']) ??
          CostFrequency.yearly,
      startMonth: (json['start_month'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$RecurringCostItemToJson(_RecurringCostItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'amount': const SafeDoubleConverter().toJson(instance.amount),
      'frequency': _$CostFrequencyEnumMap[instance.frequency]!,
      'start_month': instance.startMonth,
    };

const _$CostFrequencyEnumMap = {
  CostFrequency.monthly: 'monthly',
  CostFrequency.yearly: 'yearly',
};
