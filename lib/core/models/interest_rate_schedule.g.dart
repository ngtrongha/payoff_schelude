// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interest_rate_schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InterestRateSchedule _$InterestRateScheduleFromJson(
  Map<String, dynamic> json,
) => _InterestRateSchedule(
  id: json['id'] as String,
  loanConfigId: json['loan_config_id'] as String,
  userId: json['user_id'] as String,
  effectiveMonth: (json['effective_month'] as num).toInt(),
  effectiveDate: const NullableDateOnlyConverter().fromJson(
    json['effective_date'] as String?,
  ),
  annualRate: const SafeDoubleConverter().fromJson(json['annual_rate']),
  note: json['note'] as String? ?? '',
);

Map<String, dynamic> _$InterestRateScheduleToJson(
  _InterestRateSchedule instance,
) => <String, dynamic>{
  'id': instance.id,
  'loan_config_id': instance.loanConfigId,
  'user_id': instance.userId,
  'effective_month': instance.effectiveMonth,
  'effective_date': const NullableDateOnlyConverter().toJson(
    instance.effectiveDate,
  ),
  'annual_rate': const SafeDoubleConverter().toJson(instance.annualRate),
  'note': instance.note,
};
