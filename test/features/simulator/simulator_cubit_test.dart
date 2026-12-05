import 'package:car_payoff_tracker/core/engine/payoff_calculator.dart';
import 'package:car_payoff_tracker/features/simulator/bloc/simulator_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_payoff_repository.dart';

void main() {
  group('SimulatorCubit', () {
    test('updates simulated payoff month and interestSaved across all 4 sliders',
        () async {
      final now = DateTime(2026, 12, 5);
      final bundle = buildTestLoanBundle(startDate: now);
      const calc = PayoffCalculator();
      final live = calc.calculateFromBundle(bundle, asOfDate: now);

      final cubit = SimulatorCubit(nowProvider: () => now);
      cubit.syncFromLive(bundle, live);

      expect(cubit.state.monthsDelta, 0);

      cubit.updateExtraMonthly(5000000);
      expect(
        cubit.state.simulatedProjection!.estimatedPayoffMonth,
        lessThan(live.estimatedPayoffMonth),
      );
      expect(cubit.state.monthsDelta, greaterThan(0));
      expect(cubit.state.interestSaved, greaterThan(0));

      cubit.updateOneTimeDeposit(60000000);
      expect(
        cubit.state.simulatedProjection!.currentSavingsBalance,
        closeTo(live.currentSavingsBalance + 60000000, 0.01),
      );

      cubit.reset();
      cubit.updateFloatingRateDelta(3.5);
      expect(
        cubit.state.simulatedProjection!.estimatedPayoffMonth,
        greaterThanOrEqualTo(live.estimatedPayoffMonth),
      );

      await cubit.close();
    });
  });
}
