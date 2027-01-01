import 'dart:async';

import 'package:car_payoff_tracker/core/models/models.dart';
import 'package:car_payoff_tracker/core/repositories/payoff_repository.dart';
import 'package:uuid/uuid.dart';

/// In-memory [PayoffRepository] fake strictly for tests.
class FakePayoffRepository implements PayoffRepository {
  FakePayoffRepository({PayoffDataBundle? initialBundle})
    : _bundle = initialBundle;

  static const Uuid _uuid = Uuid();
  final StreamController<PayoffDataBundle?> _controller =
      StreamController<PayoffDataBundle?>.broadcast();

  PayoffDataBundle? _bundle;
  bool clearCacheCalled = false;

  @override
  Stream<PayoffDataBundle?> watchBundle() => _controller.stream;

  @override
  Future<PayoffDataBundle?> loadBundle() async => _bundle;

  @override
  Future<PayoffDataBundle> createInitialSetup({
    required LoanConfig loanConfig,
    required List<InterestRateSchedule> interestRates,
    List<CardInstallment> cardInstallments = const [],
  }) async {
    final created = PayoffDataBundle(
      loanConfig: loanConfig,
      interestRates: interestRates,
      cardInstallments: cardInstallments,
    );
    _commit(created);
    return created;
  }

  @override
  Future<void> updateLoanConfig(LoanConfig config) async {
    final current = _bundle;
    if (current == null) return;
    _commit(current.copyWith(loanConfig: config));
  }

  @override
  Future<void> upsertInterestRate(InterestRateSchedule rate) async {
    final current = _bundle;
    if (current == null) return;
    final list = [...current.interestRates];
    final idx = list.indexWhere((e) => e.id == rate.id);
    if (idx >= 0) {
      list[idx] = rate;
    } else {
      list.add(rate);
    }
    _commit(current.copyWith(interestRates: list));
  }

  @override
  Future<void> deleteInterestRate(String id) async {
    final current = _bundle;
    if (current == null) return;
    _commit(
      current.copyWith(
        interestRates: current.interestRates.where((e) => e.id != id).toList(),
      ),
    );
  }

  @override
  Future<void> upsertCardInstallment(CardInstallment card) async {
    final current = _bundle;
    if (current == null) return;
    final list = [...current.cardInstallments];
    final idx = list.indexWhere((e) => e.id == card.id);
    if (idx >= 0) {
      list[idx] = card;
    } else {
      list.add(card);
    }
    _commit(current.copyWith(cardInstallments: list));
  }

  @override
  Future<void> deleteCardInstallment(String id) async {
    final current = _bundle;
    if (current == null) return;
    _commit(
      current.copyWith(
        cardInstallments:
            current.cardInstallments.where((e) => e.id != id).toList(),
      ),
    );
  }

  @override
  Future<void> addTransaction(TransactionRecord record) async {
    final current = _bundle;
    if (current == null) return;
    _commit(current.copyWith(transactions: [record, ...current.transactions]));
  }

  @override
  Future<void> deleteTransaction(String id) async {
    final current = _bundle;
    if (current == null) return;
    _commit(
      current.copyWith(
        transactions: current.transactions.where((e) => e.id != id).toList(),
      ),
    );
  }

  @override
  Future<void> addSavingsLog(SavingsLog log) async {
    final current = _bundle;
    if (current == null) return;
    _commit(current.copyWith(savingsLogs: [log, ...current.savingsLogs]));
  }

  @override
  Future<void> deleteSavingsLog(String id) async {
    final current = _bundle;
    if (current == null) return;
    _commit(
      current.copyWith(
        savingsLogs: current.savingsLogs.where((e) => e.id != id).toList(),
      ),
    );
  }

  @override
  Future<void> addChargingLog(ChargingLog log) async {
    final current = _bundle;
    if (current == null) return;
    final id = log.id.isEmpty ? _uuid.v4() : log.id;
    String? linkedTxId = log.transactionId;
    var nextTxs = current.transactions;

    if (log.cost > 0 && linkedTxId == null) {
      final txId = _uuid.v4();
      final typeLabel = log.chargeType == ChargeType.ac ? 'AC' : 'DC';
      final suffix = log.note.trim().isNotEmpty ? ' · ${log.note.trim()}' : '';
      final tx = TransactionRecord(
        id: txId,
        userId: current.loanConfig.userId,
        date: log.date,
        type: TransactionType.expense,
        category: 'Sạc điện',
        amount: log.cost,
        note: 'Sạc $typeLabel ${log.startPercent}%→${log.endPercent}%$suffix',
      );
      nextTxs = [tx, ...nextTxs];
      linkedTxId = txId;
    }

    final normalized = log.copyWith(
      id: id,
      userId: current.loanConfig.userId,
      transactionId: linkedTxId,
      createdAt: (log.createdAt ?? DateTime.now()).toUtc(),
    );
    _commit(
      current.copyWith(
        transactions: nextTxs,
        chargingLogs: [normalized, ...current.chargingLogs],
      ),
    );
  }

  @override
  Future<void> deleteChargingLog(
    String id, {
    String? linkedTransactionId,
  }) async {
    final current = _bundle;
    if (current == null) return;
    final nextTxs = linkedTransactionId == null
        ? current.transactions
        : current.transactions
              .where((e) => e.id != linkedTransactionId)
              .toList();
    _commit(
      current.copyWith(
        transactions: nextTxs,
        chargingLogs: current.chargingLogs.where((e) => e.id != id).toList(),
      ),
    );
  }

  @override
  Future<void> reconcileSavingsBalance({
    required double currentBalance,
    required double targetBalance,
    required DateTime date,
    String note = 'Điều chỉnh số dư quỹ thực tế',
  }) async {
    final current = _bundle;
    if (current == null) return;
    final delta = targetBalance - currentBalance;
    if (delta.abs() < 1.0) return;
    await addSavingsLog(
      SavingsLog(
        id: _uuid.v4(),
        userId: current.loanConfig.userId,
        date: date,
        type: delta > 0 ? SavingsLogType.deposit : SavingsLogType.withdraw,
        amount: delta.abs(),
        note: note,
      ),
    );
  }

  @override
  Future<void> upsertMonthlySnapshot(MonthlySnapshot snapshot) async {
    final current = _bundle;
    if (current == null) return;
    final list = [...current.monthlySnapshots];
    final idx = list.indexWhere((e) => e.monthKey == snapshot.monthKey);
    if (idx >= 0) {
      list[idx] = snapshot;
    } else {
      list.add(snapshot);
    }
    _commit(current.copyWith(monthlySnapshots: list));
  }

  @override
  void clearCache() {
    clearCacheCalled = true;
    _bundle = null;
    if (!_controller.isClosed) {
      _controller.add(null);
    }
  }

  @override
  Future<void> dispose() async {
    await _controller.close();
  }

  void _commit(PayoffDataBundle next) {
    _bundle = next;
    if (!_controller.isClosed) {
      _controller.add(next);
    }
  }
}

/// Builds a neutral test [PayoffDataBundle] for isolated unit tests.
PayoffDataBundle buildTestLoanBundle({DateTime? startDate}) {
  final start = startDate ?? DateTime(2026, 12, 1);
  return PayoffDataBundle(
    loanConfig: LoanConfig(
      id: 'loan-1',
      userId: 'user-1',
      vehicleName: 'Xe test',
      principal: 360000000,
      termMonths: 60,
      prepaymentFeeRules: const [
        PrepaymentFeeRule(fromMonth: 1, toMonth: 12, feePercent: 2.0),
        PrepaymentFeeRule(fromMonth: 13, toMonth: 60, feePercent: 0.0),
      ],
      startDate: start,
      monthlyMaintenance: 1500000,
      bodyInsuranceMonthly: 0,
      bodyInsuranceStartMonth: 25,
      taxRate: 4.5,
      savingsInterestRate: 5.0,
      initialSavings: 20000000,
      expectedMonthlyNetIncome: 22000000,
    ),
    interestRates: const [
      InterestRateSchedule(
        id: 'rate-1',
        loanConfigId: 'loan-1',
        userId: 'user-1',
        effectiveMonth: 1,
        annualRate: 10.5,
      ),
    ],
  );
}
