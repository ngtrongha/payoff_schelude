import '../models/models.dart';

/// Reactive repository contract for all 6 Car Payoff Tracker tables.
abstract class PayoffRepository {
  bool get isCloudSynced;
  String get syncStatusLabel;

  Stream<PayoffDataBundle> watchBundle();
  Future<PayoffDataBundle> loadBundle();

  Future<void> updateLoanConfig(LoanConfig config);
  Future<void> upsertInterestRate(InterestRateSchedule rate);
  Future<void> deleteInterestRate(String id);

  Future<void> upsertCardInstallment(CardInstallment card);
  Future<void> deleteCardInstallment(String id);

  Future<void> addTransaction(TransactionRecord record);
  Future<void> deleteTransaction(String id);

  Future<void> addSavingsLog(SavingsLog log);
  Future<void> deleteSavingsLog(String id);

  /// Records a deposit or withdrawal delta so the fund matches [targetBalance].
  Future<void> reconcileSavingsBalance({
    required double currentBalance,
    required double targetBalance,
    required DateTime date,
    String note = 'Điều chỉnh số dư quỹ thực tế',
  });

  Future<void> upsertMonthlySnapshot(MonthlySnapshot snapshot);
  Future<void> resetDemoData();
  Future<void> dispose();
}
