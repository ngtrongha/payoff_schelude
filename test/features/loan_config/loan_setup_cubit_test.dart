import 'package:car_payoff_tracker/features/loan_config/bloc/loan_setup_cubit.dart';
import 'package:car_payoff_tracker/features/loan_config/bloc/loan_setup_state.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_payoff_repository.dart';

void main() {
  group('LoanSetupCubit', () {
    test('validates steps and creates real initial setup in repository',
        () async {
      final repo = FakePayoffRepository();
      final cubit = LoanSetupCubit(
        repository: repo,
        userId: 'user-1',
        now: DateTime(2026, 12, 5),
      );

      // Step 0 fails when vehicleName / principal / term are empty
      cubit.nextStep();
      expect(cubit.state.currentStep, 0);
      expect(cubit.state.errorMessage, isNotNull);

      cubit.updateVehicleName('VF 5 Plus');
      cubit.updatePrincipal(360000000);
      cubit.updateTermMonths(60);
      cubit.updateInitialSavings(25000000);
      cubit.updateExpectedMonthlyNetIncome(20000000);
      cubit.nextStep();
      expect(cubit.state.currentStep, 1);

      cubit.updateRateMilestone(
        0,
        const RateMilestoneDraft(
          effectiveMonth: 1,
          annualRate: 9.8,
          note: 'Năm đầu',
        ),
      );
      cubit.updateSavingsInterestRate(5.2);
      cubit.updateFeeYear1(3.0);
      cubit.nextStep();
      expect(cubit.state.currentStep, 2);

      cubit.updateTaxRate(4.5);
      cubit.updateMonthlyMaintenance(1200000);
      final ok = await cubit.submit();
      expect(ok, isTrue);
      expect(cubit.state.completed, isTrue);

      final loaded = await repo.loadBundle();
      expect(loaded, isNotNull);
      expect(loaded!.loanConfig.vehicleName, 'VF 5 Plus');
      expect(loaded.loanConfig.principal, 360000000);
      expect(loaded.loanConfig.initialSavings, 25000000);
      expect(loaded.interestRates.single.annualRate, 9.8);
      expect(loaded.cardInstallments, isEmpty);

      await cubit.close();
      await repo.dispose();
    });
  });
}
