import 'package:car_payoff_tracker/core/models/models.dart';
import 'package:car_payoff_tracker/core/repositories/local_demo_payoff_repository.dart';
import 'package:car_payoff_tracker/features/loan_config/bloc/loan_config_bloc.dart';
import 'package:car_payoff_tracker/features/loan_config/bloc/loan_config_event.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LoanConfigBloc', () {
    test('saves and deletes floating interest rate milestone via repository',
        () async {
      final repo = LocalDemoPayoffRepository.inMemory(
        seedReferenceDate: DateTime(2026, 12, 5),
      );
      final initial = await repo.loadBundle();
      final bloc = LoanConfigBloc(repository: repo);

      bloc.add(
        LoanConfigEvent.saveInterestRate(
          InterestRateSchedule(
            id: 'rate-m25',
            loanConfigId: initial.loanConfig.id,
            userId: initial.loanConfig.userId,
            effectiveMonth: 25,
            annualRate: 13.8,
            note: 'Điều chỉnh năm 3',
          ),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final afterAdd = await repo.loadBundle();
      expect(
        afterAdd.interestRates.any((e) => e.id == 'rate-m25'),
        isTrue,
      );
      expect(bloc.state.successMessage, isNotNull);

      bloc.add(const LoanConfigEvent.deleteInterestRate('rate-m25'));
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final afterDelete = await repo.loadBundle();
      expect(
        afterDelete.interestRates.any((e) => e.id == 'rate-m25'),
        isFalse,
      );

      await bloc.close();
      await repo.dispose();
    });
  });
}
