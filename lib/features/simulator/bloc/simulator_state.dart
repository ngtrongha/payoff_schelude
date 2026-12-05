import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/models.dart';

part 'simulator_state.freezed.dart';

@freezed
abstract class SimulatorState with _$SimulatorState {
  const SimulatorState._();

  const factory SimulatorState({
    @Default(SimulatorParams.none) SimulatorParams params,
    PayoffProjection? liveProjection,
    PayoffProjection? simulatedProjection,
    @Default(0.0) double interestSaved,
  }) = _SimulatorState;

  int get monthsDelta {
    if (liveProjection == null || simulatedProjection == null) return 0;
    return liveProjection!.estimatedPayoffMonth -
        simulatedProjection!.estimatedPayoffMonth;
  }
}
