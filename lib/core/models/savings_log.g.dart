// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'savings_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SavingsLog _$SavingsLogFromJson(Map<String, dynamic> json) => _SavingsLog(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  date: const DateOnlyConverter().fromJson(json['date'] as String),
  type: $enumDecode(_$SavingsLogTypeEnumMap, json['type']),
  amount: const SafeDoubleConverter().fromJson(json['amount']),
  note: json['note'] as String? ?? '',
);

Map<String, dynamic> _$SavingsLogToJson(_SavingsLog instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'date': const DateOnlyConverter().toJson(instance.date),
      'type': _$SavingsLogTypeEnumMap[instance.type]!,
      'amount': const SafeDoubleConverter().toJson(instance.amount),
      'note': instance.note,
    };

const _$SavingsLogTypeEnumMap = {
  SavingsLogType.deposit: 'deposit',
  SavingsLogType.withdraw: 'withdraw',
  SavingsLogType.monthlySurplus: 'monthly_surplus',
};
