import '../models/models.dart';

/// Reactive repository contract for all 6 Car Payoff Tracker tables.
///
/// Returns `null` from [loadBundle] / [watchBundle] when the authenticated user
/// has not yet created an initial loan configuration.
abstract class PayoffRepository {
  Stream<PayoffDataBundle?> watchBundle();
  Future<PayoffDataBundle?> loadBundle();

  /// Creates the initial loan configuration, floating interest schedules, and
  /// optional card installments for a newly onboarded user.
  Future<PayoffDataBundle> createInitialSetup({
    required LoanConfig loanConfig,
    required List<InterestRateSchedule> interestRates,
    List<CardInstallment> cardInstallments = const [],
  });

  Future<void> updateLoanConfig(LoanConfig config);
  Future<void> upsertInterestRate(InterestRateSchedule rate);
  Future<void> deleteInterestRate(String id);

  Future<void> upsertCardInstallment(CardInstallment card);
  Future<void> deleteCardInstallment(String id);

  Future<void> addTransaction(TransactionRecord record);
  Future<void> deleteTransaction(String id);

  Future<void> addSavingsLog(SavingsLog log);
  Future<void> deleteSavingsLog(String id);

  Future<void> addChargingLog(ChargingLog log);
  Future<void> deleteChargingLog(String id, {String? linkedTransactionId});

  /// Records a deposit or withdrawal delta so the fund matches [targetBalance].
  Future<void> reconcileSavingsBalance({
    required double currentBalance,
    required double targetBalance,
    required DateTime date,
    String note = 'Điều chỉnh số dư quỹ thực tế',
  });

  Future<void> upsertMonthlySnapshot(MonthlySnapshot snapshot);

  /// Clears in-memory cached state (e.g. on user sign-out).
  void clearCache();

  Future<void> dispose();
}
