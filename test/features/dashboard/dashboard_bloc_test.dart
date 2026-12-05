import 'package:bloc_test/bloc_test.dart';
import 'package:car_payoff_tracker/core/models/models.dart';
import 'package:car_payoff_tracker/core/repositories/local_demo_payoff_repository.dart';
import 'package:car_payoff_tracker/features/dashboard/bloc/dashboard_bloc.dart';
import 'package:car_payoff_tracker/features/dashboard/bloc/dashboard_event.dart';
import 'package:car_payoff_tracker/features/dashboard/bloc/dashboard_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DashboardBloc', () {
    late LocalDemoPayoffRepository repository;
    final fixedNow = DateTime(2026, 12, 5);

    setUp(() {
      repository = LocalDemoPayoffRepository.inMemory(
        seedReferenceDate: fixedNow,
      );
    });

    tearDown(() async {
      await repository.dispose();
    });

    blocTest<DashboardBloc, DashboardState>(
      'loads bundle and computes initial PayoffProjection on started',
      build: () => DashboardBloc(
        repository: repository,
        nowProvider: () => fixedNow,
      ),
      act: (bloc) => bloc.add(const DashboardEvent.started()),
      wait: const Duration(milliseconds: 50),
      verify: (bloc) {
        expect(bloc.state.isLoading, isFalse);
        expect(bloc.state.bundle, isNotNull);
        expect(bloc.state.projection, isNotNull);
        expect(bloc.state.projection!.currentSavingsBalance, greaterThan(0));
      },
    );

    test('immediately recalculates payoff month when savings deposit is added',
        () async {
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
          userId: 'local-user',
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
    });
  });
}
