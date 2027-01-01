import 'package:car_payoff_tracker/core/models/models.dart';
import 'package:car_payoff_tracker/features/charging/bloc/charging_log_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_payoff_repository.dart';

void main() {
  group('ChargingLogCubit', () {
    test('fails validation when endPercent <= startPercent', () async {
      final repo = FakePayoffRepository(initialBundle: buildTestLoanBundle());
      final cubit = ChargingLogCubit(
        repository: repo,
        userId: 'user-1',
        initialDate: DateTime(2026, 12, 30),
      );

      cubit.setRange(60, 60);
      final ok = await cubit.submit();
      expect(ok, isFalse);
      expect(cubit.state.errorMessage, isNotNull);
      expect((await repo.loadBundle())!.chargingLogs, isEmpty);

      await cubit.close();
      await repo.dispose();
    });

    test('inserts only ChargingLog when cost == 0 (free V-Green charge)',
        () async {
      final repo = FakePayoffRepository(initialBundle: buildTestLoanBundle());
      final cubit = ChargingLogCubit(
        repository: repo,
        userId: 'user-1',
        initialDate: DateTime(2026, 12, 30),
      );

      cubit.setRange(25, 85);
      cubit.setChargeType(ChargeType.ac);
      cubit.setCost(0);
      final ok = await cubit.submit();
      expect(ok, isTrue);

      final loaded = (await repo.loadBundle())!;
      expect(loaded.chargingLogs.length, 1);
      expect(loaded.chargingLogs.first.transactionId, isNull);
      expect(loaded.chargingLogs.first.addedPercent, 60);
      expect(loaded.transactions, isEmpty);

      await cubit.close();
      await repo.dispose();
    });

    test('inserts linked Sạc điện expense transaction when cost > 0', () async {
      final repo = FakePayoffRepository(initialBundle: buildTestLoanBundle());
      final cubit = ChargingLogCubit(
        repository: repo,
        userId: 'user-1',
        initialDate: DateTime(2026, 12, 30),
      );

      cubit.setRange(20, 80);
      cubit.setChargeType(ChargeType.dc);
      cubit.setCost(120000);
      cubit.setNote('Trạm VinFast');
      final ok = await cubit.submit();
      expect(ok, isTrue);

      final loaded = (await repo.loadBundle())!;
      expect(loaded.chargingLogs.length, 1);
      expect(loaded.transactions.length, 1);

      final tx = loaded.transactions.first;
      final log = loaded.chargingLogs.first;
      expect(tx.type, TransactionType.expense);
      expect(tx.category, 'Sạc điện');
      expect(tx.amount, 120000);
      expect(log.transactionId, tx.id);

      await repo.deleteChargingLog(log.id, linkedTransactionId: tx.id);
      final afterDelete = (await repo.loadBundle())!;
      expect(afterDelete.chargingLogs, isEmpty);
      expect(afterDelete.transactions, isEmpty);

      await cubit.close();
      await repo.dispose();
    });
  });
}
