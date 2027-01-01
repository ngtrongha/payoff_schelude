// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'charging_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChargingLog _$ChargingLogFromJson(Map<String, dynamic> json) => _ChargingLog(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  date: const DateOnlyConverter().fromJson(json['date'] as String),
  startPercent: (json['start_percent'] as num).toInt(),
  endPercent: (json['end_percent'] as num).toInt(),
  chargeType:
      $enumDecodeNullable(_$ChargeTypeEnumMap, json['charge_type']) ??
      ChargeType.dc,
  cost: json['cost'] == null
      ? 0.0
      : const SafeDoubleConverter().fromJson(json['cost']),
  transactionId: json['transaction_id'] as String?,
  note: json['note'] as String? ?? '',
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$ChargingLogToJson(_ChargingLog instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'date': const DateOnlyConverter().toJson(instance.date),
      'start_percent': instance.startPercent,
      'end_percent': instance.endPercent,
      'charge_type': _$ChargeTypeEnumMap[instance.chargeType]!,
      'cost': const SafeDoubleConverter().toJson(instance.cost),
      'transaction_id': instance.transactionId,
      'note': instance.note,
      'created_at': instance.createdAt?.toIso8601String(),
    };

const _$ChargeTypeEnumMap = {ChargeType.ac: 'ac', ChargeType.dc: 'dc'};
