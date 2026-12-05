import 'package:freezed_annotation/freezed_annotation.dart';

part 'simulator_params.freezed.dart';

/// Parameters for What-if Simulator projections.
@freezed
abstract class SimulatorParams with _$SimulatorParams {
  const SimulatorParams._();

  const factory SimulatorParams({
    @Default(0.0) double extraMonthlySavings,
    @Default(0.0) double oneTimeLumpSumDeposit,
    @Default(0.0) double floatingRateDeltaPercent,
    double? savingsInterestRateOverride,
    double? fixedMonthlySavingsOverride,
  }) = _SimulatorParams;

  static const none = SimulatorParams();

  bool get isDefault =>
      extraMonthlySavings == 0.0 &&
      oneTimeLumpSumDeposit == 0.0 &&
      floatingRateDeltaPercent == 0.0 &&
      savingsInterestRateOverride == null &&
      fixedMonthlySavingsOverride == null;
}
