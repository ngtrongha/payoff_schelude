import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../models/models.dart';
import 'payoff_repository.dart';

/// Live Supabase PostgreSQL repository backed by RLS on all 6 tables.
class SupabasePayoffRepository implements PayoffRepository {
  SupabasePayoffRepository(this._client);

  static const Uuid _uuid = Uuid();

  final SupabaseClient _client;
  final StreamController<PayoffDataBundle> _controller =
      StreamController<PayoffDataBundle>.broadcast();

  PayoffDataBundle? _cached;

  String get _requireUserId {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw StateError('Vui lòng đăng nhập Supabase để đồng bộ dữ liệu.');
    }
    return user.id;
  }

  @override
  bool get isCloudSynced => true;

  @override
  String get syncStatusLabel => 'Đã đồng bộ Supabase';

  @override
  Stream<PayoffDataBundle> watchBundle() => _controller.stream;

  @override
  Future<PayoffDataBundle> loadBundle() async {
    final userId = _requireUserId;

    var loanRows = await _client
        .from('loan_configs')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: true)
        .limit(1);

    if (loanRows.isEmpty) {
      await _client.rpc('seed_default_vinfast_limo_green');
      loanRows = await _client
          .from('loan_configs')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: true)
          .limit(1);
    }

    final loanConfig = LoanConfig.fromJson(
      Map<String, dynamic>.from(loanRows.first),
    );

    final results = await Future.wait<List<Map<String, dynamic>>>([
      _client
          .from('interest_rate_schedules')
          .select()
          .eq('loan_config_id', loanConfig.id)
          .order('effective_month', ascending: true),
      _client
          .from('card_installments')
          .select()
          .eq('user_id', userId)
          .order('start_date', ascending: true),
      _client
          .from('transactions')
          .select()
          .eq('user_id', userId)
          .order('date', ascending: false),
      _client
          .from('savings_logs')
          .select()
          .eq('user_id', userId)
          .order('date', ascending: false),
      _client
          .from('monthly_snapshots')
          .select()
          .eq('user_id', userId)
          .order('month_key', ascending: true),
    ]);

    final bundle = PayoffDataBundle(
      loanConfig: loanConfig,
      interestRates: results[0].map(InterestRateSchedule.fromJson).toList(),
      cardInstallments: results[1].map(CardInstallment.fromJson).toList(),
      transactions: results[2].map(TransactionRecord.fromJson).toList(),
      savingsLogs: results[3].map(SavingsLog.fromJson).toList(),
      monthlySnapshots: results[4].map(MonthlySnapshot.fromJson).toList(),
    );

    _cached = bundle;
    if (!_controller.isClosed) {
      _controller.add(bundle);
    }
    return bundle;
  }

  @override
  Future<void> updateLoanConfig(LoanConfig config) async {
    final userId = _requireUserId;
    final payload = config.copyWith(userId: userId).toJson();
    await _client.from('loan_configs').upsert(payload);
    await loadBundle();
  }

  @override
  Future<void> upsertInterestRate(InterestRateSchedule rate) async {
    final userId = _requireUserId;
    final id = rate.id.isEmpty ? _uuid.v4() : rate.id;
    final payload = rate.copyWith(id: id, userId: userId).toJson();
    await _client.from('interest_rate_schedules').upsert(payload);
    await loadBundle();
  }

  @override
  Future<void> deleteInterestRate(String id) async {
    await _client.from('interest_rate_schedules').delete().eq('id', id);
    await loadBundle();
  }

  @override
  Future<void> upsertCardInstallment(CardInstallment card) async {
    final userId = _requireUserId;
    final id = card.id.isEmpty ? _uuid.v4() : card.id;
    final payload = card.copyWith(id: id, userId: userId).toJson();
    await _client.from('card_installments').upsert(payload);
    await loadBundle();
  }

  @override
  Future<void> deleteCardInstallment(String id) async {
    await _client.from('card_installments').delete().eq('id', id);
    await loadBundle();
  }

  @override
  Future<void> addTransaction(TransactionRecord record) async {
    final userId = _requireUserId;
    final id = record.id.isEmpty ? _uuid.v4() : record.id;
    final payload = record.copyWith(id: id, userId: userId).toJson();
    await _client.from('transactions').insert(payload);
    await loadBundle();
  }

  @override
  Future<void> deleteTransaction(String id) async {
    await _client.from('transactions').delete().eq('id', id);
    await loadBundle();
  }

  @override
  Future<void> addSavingsLog(SavingsLog log) async {
    final userId = _requireUserId;
    final id = log.id.isEmpty ? _uuid.v4() : log.id;
    final payload = log.copyWith(id: id, userId: userId).toJson();
    await _client.from('savings_logs').insert(payload);
    await loadBundle();
  }

  @override
  Future<void> deleteSavingsLog(String id) async {
    await _client.from('savings_logs').delete().eq('id', id);
    await loadBundle();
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
    final userId = _requireUserId;
    final log = SavingsLog(
      id: _uuid.v4(),
      userId: userId,
      date: DateTime(date.year, date.month, date.day),
      type: delta > 0 ? SavingsLogType.deposit : SavingsLogType.withdraw,
      amount: delta.abs(),
      note: note,
    );
    await _client.from('savings_logs').insert(log.toJson());
    await loadBundle();
  }

  @override
  Future<void> upsertMonthlySnapshot(MonthlySnapshot snapshot) async {
    final userId = _requireUserId;
    final id = snapshot.id.isEmpty ? _uuid.v4() : snapshot.id;
    final payload = snapshot.copyWith(id: id, userId: userId).toJson();
    await _client
        .from('monthly_snapshots')
        .upsert(payload, onConflict: 'user_id,month_key');
    await loadBundle();
  }

  @override
  Future<void> resetDemoData() async {
    // Cloud data is not wiped automatically via resetDemoData; just refresh.
    if (_cached != null && !_controller.isClosed) {
      _controller.add(_cached!);
    }
    await loadBundle();
  }

  @override
  Future<void> dispose() async {
    await _controller.close();
  }
}
