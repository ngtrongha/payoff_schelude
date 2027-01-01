import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/charging_log.dart';

part 'charging_log_state.freezed.dart';

@freezed
abstract class ChargingLogState with _$ChargingLogState {
  const ChargingLogState._();

  const factory ChargingLogState({
    @Default(20) int startPercent,
    @Default(80) int endPercent,
    @Default(ChargeType.dc) ChargeType chargeType,
    @Default(0.0) double cost,
    required DateTime date,
    @Default('') String note,
    @Default(false) bool isSubmitting,
    @Default(false) bool submitted,
    String? errorMessage,
  }) = _ChargingLogState;

  int get addedPercent => (endPercent - startPercent).clamp(0, 100);
}
