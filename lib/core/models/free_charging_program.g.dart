// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'free_charging_program.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FreeChargingTimeSlot _$FreeChargingTimeSlotFromJson(
  Map<String, dynamic> json,
) => _FreeChargingTimeSlot(
  startMinutes: (json['start_minutes'] as num).toInt(),
  endMinutes: (json['end_minutes'] as num).toInt(),
);

Map<String, dynamic> _$FreeChargingTimeSlotToJson(
  _FreeChargingTimeSlot instance,
) => <String, dynamic>{
  'start_minutes': instance.startMinutes,
  'end_minutes': instance.endMinutes,
};

_FreeChargingProgram _$FreeChargingProgramFromJson(
  Map<String, dynamic> json,
) => _FreeChargingProgram(
  id: json['id'] as String,
  name: json['name'] as String,
  timeSlots:
      (json['time_slots'] as List<dynamic>?)
          ?.map((e) => FreeChargingTimeSlot.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  daysOfWeek:
      (json['days_of_week'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [1, 2, 3, 4, 5, 6, 7],
  expiresAt: const NullableDateOnlyConverter().fromJson(
    json['expires_at'] as String?,
  ),
  chargerScope:
      $enumDecodeNullable(_$FreeChargeScopeEnumMap, json['charger_scope']) ??
      FreeChargeScope.all,
  monthlyFreeSessionLimit: (json['monthly_free_session_limit'] as num?)
      ?.toInt(),
  note: json['note'] as String? ?? '',
  isEnabled: json['is_enabled'] as bool? ?? true,
);

Map<String, dynamic> _$FreeChargingProgramToJson(
  _FreeChargingProgram instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'time_slots': instance.timeSlots.map((e) => e.toJson()).toList(),
  'days_of_week': instance.daysOfWeek,
  'expires_at': const NullableDateOnlyConverter().toJson(instance.expiresAt),
  'charger_scope': _$FreeChargeScopeEnumMap[instance.chargerScope]!,
  'monthly_free_session_limit': instance.monthlyFreeSessionLimit,
  'note': instance.note,
  'is_enabled': instance.isEnabled,
};

const _$FreeChargeScopeEnumMap = {
  FreeChargeScope.all: 'all',
  FreeChargeScope.ac: 'ac',
  FreeChargeScope.dc: 'dc',
};
