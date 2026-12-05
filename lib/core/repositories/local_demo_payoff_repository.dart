import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../models/models.dart';
import '../utils/formatters.dart';
import 'payoff_repository.dart';

/// Offline/Demo repository backed by [SharedPreferences] and an in-memory seed
/// for VinFast Limo Green. Broadcasts every change immediately.
class LocalDemoPayoffRepository implements PayoffRepository {
  LocalDemoPayoffRepository({
    this._prefs,
    this._seedReferenceDate,
  }) : _usePersistence = true;

  /// Pure in-memory constructor for unit & BLoC tests.
  LocalDemoPayoffRepository.inMemory({
    PayoffDataBundle? initialBundle,
    this._seedReferenceDate,
  }) : _prefs = null,
       _usePersistence = false,
       _cached = initialBundle;

  static const String _storageKey = 'car_payoff_local_bundle_v1';
  static const Uuid _uuid = Uuid();

  final SharedPreferences? _prefs;
  final DateTime? _seedReferenceDate;
  final bool _usePersistence;
  final StreamController<PayoffDataBundle> _controller =
      StreamController<PayoffDataBundle>.broadcast();

  PayoffDataBundle? _cached;

  @override
  bool get isCloudSynced => false;

  @override
  String get syncStatusLabel => 'Dữ liệu mẫu cục bộ';

  @override
  Stream<PayoffDataBundle> watchBundle() => _controller.stream;

  @override
  Future<PayoffDataBundle> loadBundle() async {
    if (_cached != null) return _cached!;
    if (_usePersistence && _prefs != null) {
      final raw = _prefs.getString(_storageKey);
      if (raw != null && raw.isNotEmpty) {
        try {
          final decoded = jsonDecode(raw) as Map<String, dynamic>;
          _cached = _bundleFromStorageJson(decoded);
          return _cached!;
        } catch (_) {
          // Fall back to fresh default seed if corrupted.
        }
      }
    }
    _cached = _buildDefaultSeed(_seedReferenceDate ?? DateTime.now());
    await _persist();
    return _cached!;
  }

  @override
  Future<void> updateLoanConfig(LoanConfig config) async {
    final current = await loadBundle();
    await _commit(current.copyWith(loanConfig: config));
  }

  @override
  Future<void> upsertInterestRate(InterestRateSchedule rate) async {
    final current = await loadBundle();
    final updated = [...current.interestRates];
    final idx = updated.indexWhere((e) => e.id == rate.id);
    if (idx >= 0) {
      updated[idx] = rate;
    } else {
      updated.add(
        rate.id.isEmpty ? rate.copyWith(id: _uuid.v4()) : rate,
      );
    }
    updated.sort((a, b) => a.effectiveMonth.compareTo(b.effectiveMonth));
    await _commit(current.copyWith(interestRates: updated));
  }

  @override
  Future<void> deleteInterestRate(String id) async {
    final current = await loadBundle();
    final updated = current.interestRates.where((e) => e.id != id).toList();
    await _commit(current.copyWith(interestRates: updated));
  }

  @override
  Future<void> upsertCardInstallment(CardInstallment card) async {
    final current = await loadBundle();
    final updated = [...current.cardInstallments];
    final idx = updated.indexWhere((e) => e.id == card.id);
    if (idx >= 0) {
      updated[idx] = card;
    } else {
      updated.add(card.id.isEmpty ? card.copyWith(id: _uuid.v4()) : card);
    }
    await _commit(current.copyWith(cardInstallments: updated));
  }

  @override
  Future<void> deleteCardInstallment(String id) async {
    final current = await loadBundle();
    final updated = current.cardInstallments.where((e) => e.id != id).toList();
    await _commit(current.copyWith(cardInstallments: updated));
  }

  @override
  Future<void> addTransaction(TransactionRecord record) async {
    final current = await loadBundle();
    final item = record.id.isEmpty ? record.copyWith(id: _uuid.v4()) : record;
    final updated = [item, ...current.transactions];
    await _commit(current.copyWith(transactions: updated));
  }

  @override
  Future<void> deleteTransaction(String id) async {
    final current = await loadBundle();
    final updated = current.transactions.where((e) => e.id != id).toList();
    await _commit(current.copyWith(transactions: updated));
  }

  @override
  Future<void> addSavingsLog(SavingsLog log) async {
    final current = await loadBundle();
    final item = log.id.isEmpty ? log.copyWith(id: _uuid.v4()) : log;
    final updated = [item, ...current.savingsLogs];
    await _commit(current.copyWith(savingsLogs: updated));
  }

  @override
  Future<void> deleteSavingsLog(String id) async {
    final current = await loadBundle();
    final updated = current.savingsLogs.where((e) => e.id != id).toList();
    await _commit(current.copyWith(savingsLogs: updated));
  }

  @override
  Future<void> reconcileSavingsBalance({
    required double currentBalance,
    required double targetBalance,
    required DateTime date,
    String note = 'Điều chỉnh số dư quỹ thực tế',
  }) async {
    final delta = targetBalance - currentBalance;
    if (delta.abs() < 1.0) return;
    final current = await loadBundle();
    final log = SavingsLog(
      id: _uuid.v4(),
      userId: current.loanConfig.userId,
      date: DateTime(date.year, date.month, date.day),
      type: delta > 0 ? SavingsLogType.deposit : SavingsLogType.withdraw,
      amount: delta.abs(),
      note: note,
    );
    await _commit(current.copyWith(savingsLogs: [log, ...current.savingsLogs]));
  }

  @override
  Future<void> upsertMonthlySnapshot(MonthlySnapshot snapshot) async {
    final current = await loadBundle();
    final updated = [...current.monthlySnapshots];
    final idx = updated.indexWhere((e) => e.monthKey == snapshot.monthKey);
    if (idx >= 0) {
      updated[idx] = snapshot;
    } else {
      updated.add(
        snapshot.id.isEmpty ? snapshot.copyWith(id: _uuid.v4()) : snapshot,
      );
    }
    updated.sort((a, b) => a.monthKey.compareTo(b.monthKey));
    await _commit(current.copyWith(monthlySnapshots: updated));
  }

  @override
  Future<void> resetDemoData() async {
    final fresh = _buildDefaultSeed(_seedReferenceDate ?? DateTime.now());
    await _commit(fresh);
  }

  @override
  Future<void> dispose() async {
    await _controller.close();
  }

  Future<void> _commit(PayoffDataBundle next) async {
    _cached = next;
    await _persist();
    if (!_controller.isClosed) {
      _controller.add(next);
    }
  }

  Future<void> _persist() async {
    if (!_usePersistence || _prefs == null || _cached == null) return;
    await _prefs.setString(_storageKey, jsonEncode(_bundleToStorageJson(_cached!)));
  }

  PayoffDataBundle _buildDefaultSeed(DateTime referenceDate) {
    final startDate = DateTime(referenceDate.year, referenceDate.month - 7, 1);
    final loan = LoanConfig.defaultVinFastLimoGreen(
      startDate: startDate,
    ).copyWith(
      initialSavings: 20000000,
      expectedMonthlyNetIncome: 25500000,
    );

    final rates = InterestRateSchedule.defaultSchedules(loanConfigId: loan.id);
    final cards = [CardInstallment.defaultTpBankEvo(startDate: startDate)];

    // Generate 7 realistic closed actual months (M1..M7) so Dashboard & Schedule
    // showcase both closed actual history and projected payoff convergence.
    final snapshots = <MonthlySnapshot>[];
    double remainingDebt = loan.principal;
    double savings = loan.initialSavings;
    const principalMonthly = 4875000.0;
    const cardMonthly = 56000000.0 / 12.0;
    const cardFeeM1 = 56000000.0 * 0.0699;
    const monthlyCashIns = [
      26800000.0,
      25200000.0,
      24600000.0,
      25900000.0,
      24100000.0,
      26400000.0,
      25300000.0,
    ];

    for (var m = 1; m <= 7; m++) {
      final mDate = AppFormatters.dateForMonthIndex(startDate, m);
      final interest = remainingDebt * (11.0 / 100.0 / 12.0);
      final obligation =
          principalMonthly +
          interest +
          cardMonthly +
          (m == 1 ? cardFeeM1 : 0.0) +
          loan.monthlyMaintenance;
      final cashIn = monthlyCashIns[m - 1];
      final surplus = cashIn - obligation;
      savings += surplus;
      remainingDebt -= principalMonthly;

      snapshots.add(
        MonthlySnapshot(
          id: 'snap-m$m',
          userId: loan.userId,
          monthKey: AppFormatters.monthKeyFromDate(mDate),
          actualCashIn: cashIn,
          actualObligation: obligation,
          monthlySurplus: surplus,
          actualSavingsBalance: savings,
          remainingDebt: remainingDebt,
        ),
      );
    }

    // Current month (M8) live ride-hailing transactions & extra savings deposit.
    final curMonthStart = DateTime(referenceDate.year, referenceDate.month, 1);
    final transactions = <TransactionRecord>[
      TransactionRecord(
        id: 'tx-seed-1',
        userId: loan.userId,
        date: curMonthStart.add(const Duration(days: 1)),
        type: TransactionType.income,
        category: 'Xanh SM Platform',
        amount: 16200000,
        note: 'Doanh thu nửa đầu tháng',
      ),
      TransactionRecord(
        id: 'tx-seed-2',
        userId: loan.userId,
        date: curMonthStart.add(const Duration(days: 2)),
        type: TransactionType.income,
        category: 'Grab',
        amount: 6400000,
        note: 'Chuyến sân bay & giờ cao điểm',
      ),
      TransactionRecord(
        id: 'tx-seed-3',
        userId: loan.userId,
        date: curMonthStart.add(const Duration(days: 3)),
        type: TransactionType.income,
        category: 'Khách ngoài',
        amount: 4200000,
        note: 'Hợp đồng đi tỉnh cuối tuần',
      ),
      TransactionRecord(
        id: 'tx-seed-4',
        userId: loan.userId,
        date: curMonthStart.add(const Duration(days: 3)),
        type: TransactionType.expense,
        category: 'Sạc điện',
        amount: 794000,
        note: 'Phí trạm sạc nhanh',
      ),
    ];

    final savingsLogs = <SavingsLog>[
      SavingsLog(
        id: 'sav-seed-1',
        userId: loan.userId,
        date: AppFormatters.dateForMonthIndex(startDate, 4),
        type: SavingsLogType.deposit,
        amount: 15000000,
        note: 'Nạp thêm tiền tích lũy gia đình',
      ),
      SavingsLog(
        id: 'sav-seed-2',
        userId: loan.userId,
        date: curMonthStart.add(const Duration(days: 3)),
        type: SavingsLogType.deposit,
        amount: 12000000,
        note: 'Thưởng doanh số tài xế',
      ),
    ];

    return PayoffDataBundle(
      loanConfig: loan,
      interestRates: rates,
      cardInstallments: cards,
      transactions: transactions,
      savingsLogs: savingsLogs,
      monthlySnapshots: snapshots,
    );
  }

  Map<String, dynamic> _bundleToStorageJson(PayoffDataBundle bundle) {
    return {
      'loan_config': bundle.loanConfig.toJson(),
      'interest_rates': bundle.interestRates.map((e) => e.toJson()).toList(),
      'card_installments':
          bundle.cardInstallments.map((e) => e.toJson()).toList(),
      'transactions': bundle.transactions.map((e) => e.toJson()).toList(),
      'savings_logs': bundle.savingsLogs.map((e) => e.toJson()).toList(),
      'monthly_snapshots':
          bundle.monthlySnapshots.map((e) => e.toJson()).toList(),
    };
  }

  PayoffDataBundle _bundleFromStorageJson(Map<String, dynamic> json) {
    return PayoffDataBundle(
      loanConfig: LoanConfig.fromJson(
        Map<String, dynamic>.from(json['loan_config'] as Map),
      ),
      interestRates: (json['interest_rates'] as List<dynamic>? ?? [])
          .map(
            (e) => InterestRateSchedule.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList(),
      cardInstallments: (json['card_installments'] as List<dynamic>? ?? [])
          .map(
            (e) => CardInstallment.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList(),
      transactions: (json['transactions'] as List<dynamic>? ?? [])
          .map(
            (e) =>
                TransactionRecord.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList(),
      savingsLogs: (json['savings_logs'] as List<dynamic>? ?? [])
          .map((e) => SavingsLog.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      monthlySnapshots: (json['monthly_snapshots'] as List<dynamic>? ?? [])
          .map(
            (e) =>
                MonthlySnapshot.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList(),
    );
  }
}
