// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prepayment_fee_rule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PrepaymentFeeRule _$PrepaymentFeeRuleFromJson(Map<String, dynamic> json) =>
    _PrepaymentFeeRule(
      fromMonth: (json['from_month'] as num).toInt(),
      toMonth: (json['to_month'] as num).toInt(),
      feePercent: const SafeDoubleConverter().fromJson(json['fee_percent']),
    );

Map<String, dynamic> _$PrepaymentFeeRuleToJson(_PrepaymentFeeRule instance) =>
    <String, dynamic>{
      'from_month': instance.fromMonth,
      'to_month': instance.toMonth,
      'fee_percent': const SafeDoubleConverter().toJson(instance.feePercent),
    };
