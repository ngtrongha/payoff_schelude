import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_converters.dart';

part 'charging_log.freezed.dart';
part 'charging_log.g.dart';

enum ChargeType { ac, dc }

/// EV battery charging session log used by the battery health advisor.
@freezed
abstract class ChargingLog with _$ChargingLog {
  const ChargingLog._();

  const factory ChargingLog({
    required String id,
    required String userId,
    @DateOnlyConverter() required DateTime date,
    required int startPercent,
    required int endPercent,
    @Default(ChargeType.dc) ChargeType chargeType,
    @SafeDoubleConverter() @Default(0.0) double cost,
    String? transactionId,
    @Default('') String note,
    DateTime? createdAt,
  }) = _ChargingLog;

  factory ChargingLog.fromJson(Map<String, dynamic> json) =>
      _$ChargingLogFromJson(json);

  int get addedPercent => (endPercent - startPercent).clamp(0, 100);
}
