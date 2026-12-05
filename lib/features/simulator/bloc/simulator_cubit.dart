import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/engine/payoff_calculator.dart';
import '../../../core/models/models.dart';
import 'simulator_state.dart';

/// Cubit managing What-if Simulator sliders and real-time payoff comparison.
class SimulatorCubit extends Cubit<SimulatorState> {
  SimulatorCubit({
    this._calculator = const PayoffCalculator(),
    DateTime Function()? nowProvider,
  }) : _nowProvider = nowProvider ?? DateTime.now,
       super(const SimulatorState());

  final PayoffCalculator _calculator;
  final DateTime Function() _nowProvider;
  PayoffDataBundle? _bundle;

  void syncFromLive(
    PayoffDataBundle bundle,
    PayoffProjection liveProjection,
  ) {
    _bundle = bundle;
    final currentParams = state.params.savingsInterestRateOverride == null
        ? state.params.copyWith(
            savingsInterestRateOverride: bundle.loanConfig.savingsInterestRate,
          )
        : state.params;

    _recompute(
      bundle: bundle,
      liveProjection: liveProjection,
      params: currentParams,
    );
  }

  void updateExtraMonthly(double value) {
    _updateParams(state.params.copyWith(extraMonthlySavings: value));
  }

  void updateOneTimeDeposit(double value) {
    _updateParams(state.params.copyWith(oneTimeLumpSumDeposit: value));
  }

  void updateFloatingRateDelta(double value) {
    _updateParams(state.params.copyWith(floatingRateDeltaPercent: value));
  }

  void updateSavingsRate(double value) {
    _updateParams(state.params.copyWith(savingsInterestRateOverride: value));
  }

  void reset() {
    final defaultRate = _bundle?.loanConfig.savingsInterestRate ?? 5.0;
    _updateParams(
      SimulatorParams(savingsInterestRateOverride: defaultRate),
    );
  }

  void _updateParams(SimulatorParams nextParams) {
    final bundle = _bundle;
    final live = state.liveProjection;
    if (bundle == null || live == null) {
      emit(state.copyWith(params: nextParams));
      return;
    }
    _recompute(bundle: bundle, liveProjection: live, params: nextParams);
  }

  void _recompute({
    required PayoffDataBundle bundle,
    required PayoffProjection liveProjection,
    required SimulatorParams params,
  }) {
    final simulated = _calculator.calculateFromBundle(
      bundle,
      simulator: params,
      asOfDate: _nowProvider(),
      baselinePayoffMonthOverride: liveProjection.estimatedPayoffMonth,
    );
    emit(
      state.copyWith(
        params: params,
        liveProjection: liveProjection,
        simulatedProjection: simulated,
        interestSaved:
            liveProjection.totalInterestPaid - simulated.totalInterestPaid,
      ),
    );
  }
}
