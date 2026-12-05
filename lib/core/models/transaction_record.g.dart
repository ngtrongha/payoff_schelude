// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransactionRecord _$TransactionRecordFromJson(Map<String, dynamic> json) =>
    _TransactionRecord(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      date: const DateOnlyConverter().fromJson(json['date'] as String),
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      category: json['category'] as String,
      amount: const SafeDoubleConverter().fromJson(json['amount']),
      note: json['note'] as String? ?? '',
    );

Map<String, dynamic> _$TransactionRecordToJson(_TransactionRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'date': const DateOnlyConverter().toJson(instance.date),
      'type': _$TransactionTypeEnumMap[instance.type]!,
      'category': instance.category,
      'amount': const SafeDoubleConverter().toJson(instance.amount),
      'note': instance.note,
    };

const _$TransactionTypeEnumMap = {
  TransactionType.income: 'income',
  TransactionType.expense: 'expense',
};
