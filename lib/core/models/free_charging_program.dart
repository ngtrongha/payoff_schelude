import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_converters.dart';

part 'free_charging_program.freezed.dart';
part 'free_charging_program.g.dart';

enum FreeChargeScope { all, ac, dc }

/// Daily time window in minutes from midnight (`0..1439` start, `0..1440` end).
/// Supports all-day (`0..1440`) and overnight (`endMinutes <= startMinutes`).
@freezed
abstract class FreeChargingTimeSlot with _$FreeChargingTimeSlot {
  const FreeChargingTimeSlot._();

  const factory FreeChargingTimeSlot({
    required int startMinutes,
    required int endMinutes,
  }) = _FreeChargingTimeSlot;

  factory FreeChargingTimeSlot.fromJson(Map<String, dynamic> json) =>
      _$FreeChargingTimeSlotFromJson(json);

  bool get isAllDay => startMinutes == 0 && endMinutes == 1440;

  bool get crossesMidnight => !isAllDay && endMinutes <= startMinutes;

  String get formattedRange => isAllDay
      ? 'Cả ngày (00:00–24:00)'
      : '${formatMinutes(startMinutes)}–${formatMinutes(endMinutes)}';

  static String formatMinutes(int minutes) {
    if (minutes >= 1440) return '24:00';
    final clamped = minutes.clamp(0, 1439);
    final h = (clamped ~/ 60).toString().padLeft(2, '0');
    final m = (clamped % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }
}

/// Configurable free EV charging promotion tracked by time slots, weekdays,
/// expiration date, charger scope, and optional monthly free session quota.
@freezed
abstract class FreeChargingProgram with _$FreeChargingProgram {
  const FreeChargingProgram._();

  const factory FreeChargingProgram({
    required String id,
    required String name,
    @Default([]) List<FreeChargingTimeSlot> timeSlots,
    @Default([1, 2, 3, 4, 5, 6, 7]) List<int> daysOfWeek,
    @NullableDateOnlyConverter() DateTime? expiresAt,
    @Default(FreeChargeScope.all) FreeChargeScope chargerScope,
    int? monthlyFreeSessionLimit,
    @Default('') String note,
    @Default(true) bool isEnabled,
  }) = _FreeChargingProgram;

  factory FreeChargingProgram.fromJson(Map<String, dynamic> json) =>
      _$FreeChargingProgramFromJson(json);
}
