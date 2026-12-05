import 'package:bloc_test/bloc_test.dart';
import 'package:car_payoff_tracker/core/models/models.dart';
import 'package:car_payoff_tracker/features/dashboard/bloc/dashboard_bloc.dart';
import 'package:car_payoff_tracker/features/dashboard/bloc/dashboard_event.dart';
import 'package:car_payoff_tracker/features/dashboard/bloc/dashboard_state.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_payoff_repository.dart';

void main() {
  group('DashboardBloc', () {
    final fixedNow = DateTime(2026, 12, 5);

    blocTest<DashboardBloc, DashboardState>(
      'emits needsLoanSetup=true when repository has no loan config yet',
      build: () => DashboardBloc(
        repository: FakePayoffRepository(initialBundle: null),
        nowProvider: () => fixedNow,
      ),
      act: (bloc) => bloc.add(const DashboardEvent.started()),
      wait: const Duration(milliseconds: 50),
      verify: (bloc) {
        expect(bloc.state.isLoading, isFalse);
        expect(bloc.state.needsLoanSetup, isTrue);
        expect(bloc.state.bundle, isNull);
      },
    );

    blocTest<DashboardBloc, DashboardState>(
      'loads bundle and computes PayoffProjection when loan exists',
      build: () => DashboardBloc(
        repository: FakePayoffRepository(
          initialBundle: buildTestLoanBundle(startDate: fixedNow),
        ),
        nowProvider: () => fixedNow,
      ),
      act: (bloc) => bloc.add(const DashboardEvent.started()),
      wait: const Duration(milliseconds: 50),
      verify: (bloc) {
        expect(bloc.state.isLoading, isFalse);
        expect(bloc.state.needsLoanSetup, isFalse);
        expect(bloc.state.projection, isNotNull);
        expect(bloc.state.projection!.currentSavingsBalance, 20000000);
      },
    );

    test('immediately recalculates payoff month when savings deposit is added',
        () async {
      final repository = FakePayoffRepository(
        initialBundle: buildTestLoanBundle(startDate: fixedNow),
      );
      final bloc = DashboardBloc(
        repository: repository,
        nowProvider: () => fixedNow,
      );
      bloc.add(const DashboardEvent.started());
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final initialProjection = bloc.state.projection!;
      await repository.addSavingsLog(
        SavingsLog(
          id: 'test-dep',
          userId: 'user-1',
          date: fixedNow,
          type: SavingsLogType.deposit,
          amount: 50000000,
          note: 'Nạp kiểm chứng',
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final updatedProjection = bloc.state.projection!;
      expect(
        updatedProjection.currentSavingsBalance,
        closeTo(initialProjection.currentSavingsBalance + 50000000, 0.01),
      );
      expect(
        updatedProjection.estimatedPayoffMonth,
        lessThan(initialProjection.estimatedPayoffMonth),
      );

      await bloc.close();
      await repository.dispose();
    });
  });
}
