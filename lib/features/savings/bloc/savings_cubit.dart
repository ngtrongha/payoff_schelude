import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../../core/engine/payoff_calculator.dart';
import '../../../core/models/models.dart';
import '../../../core/repositories/payoff_repository.dart';
import 'savings_state.dart';

/// Cubit for updating the Lump-Sum Savings Fund (`Nạp thêm` / `Rút bớt` /
/// `Điều chỉnh số dư thực tế`) with live payoff-date impact preview.
class SavingsCubit extends Cubit<SavingsState> {
  SavingsCubit({
    required this._repository,
    required this._bundle,
    required PayoffProjection currentProjection,
    SavingsOperationMode initialMode = SavingsOperationMode.deposit,
    this._calculator = const PayoffCalculator(),
    DateTime? initialDate,
    DateTime Function()? nowProvider,
  }) : _currentProjection = currentProjection,
       _nowProvider = nowProvider ?? DateTime.now,
       super(
         SavingsState(
           mode: initialMode,
           amount: initialMode == SavingsOperationMode.reconcile
               ? currentProjection.currentSavingsBalance.roundToDouble()
               : 0.0,
           date: initialDate ?? DateTime.now(),
           currentBalance: currentProjection.currentSavingsBalance,
           currentPayoffMonth: currentProjection.estimatedPayoffMonth,
           previewProjection: currentProjection,
           previewMonthsDelta: 0,
           previewNewBalance: currentProjection.currentSavingsBalance,
         ),
       ) {
    _recomputePreview();
  }

  static const Uuid _uuid = Uuid();
  final PayoffRepository _repository;
  final PayoffDataBundle _bundle;
  final PayoffProjection _currentProjection;
  final PayoffCalculator _calculator;
  final DateTime Function() _nowProvider;

  void setMode(SavingsOperationMode mode) {
    final nextAmount = mode == SavingsOperationMode.reconcile
        ? state.currentBalance.roundToDouble()
        : (state.mode == SavingsOperationMode.reconcile ? 0.0 : state.amount);
    emit(state.copyWith(mode: mode, amount: nextAmount, errorMessage: null));
    _recomputePreview();
  }

  void setAmount(double amount) {
    emit(
      state.copyWith(
        amount: amount < 0 ? 0.0 : amount,
        errorMessage: null,
      ),
    );
    _recomputePreview();
  }

  void addAmount(double delta) {
    setAmount(state.amount + delta);
  }

  void setDate(DateTime date) {
    emit(state.copyWith(date: DateTime(date.year, date.month, date.day)));
    _recomputePreview();
  }

  void setNote(String note) {
    emit(state.copyWith(note: note));
  }

  void _recomputePreview() {
    final hypotheticalLog = _buildHypotheticalLog();
    if (hypotheticalLog == null) {
      emit(
        state.copyWith(
          previewProjection: _currentProjection,
          previewMonthsDelta: 0,
          previewNewBalance: _currentProjection.currentSavingsBalance,
        ),
      );
      return;
    }

    final previewBundle = _bundle.copyWith(
      savingsLogs: [hypotheticalLog, ..._bundle.savingsLogs],
    );
    final preview = _calculator.calculateFromBundle(
      previewBundle,
      asOfDate: _nowProvider(),
      baselinePayoffMonthOverride: _currentProjection.estimatedPayoffMonth,
    );

    emit(
      state.copyWith(
        previewProjection: preview,
        previewMonthsDelta:
            _currentProjection.estimatedPayoffMonth -
            preview.estimatedPayoffMonth,
        previewNewBalance: preview.currentSavingsBalance,
      ),
    );
  }

  SavingsLog? _buildHypotheticalLog() {
    switch (state.mode) {
      case SavingsOperationMode.deposit:
        if (state.amount <= 0) return null;
        return SavingsLog(
          id: 'preview-log',
          userId: _bundle.loanConfig.userId,
          date: state.date,
          type: SavingsLogType.deposit,
          amount: state.amount,
          note: state.note,
        );
      case SavingsOperationMode.withdraw:
        if (state.amount <= 0) return null;
        return SavingsLog(
          id: 'preview-log',
          userId: _bundle.loanConfig.userId,
          date: state.date,
          type: SavingsLogType.withdraw,
          amount: state.amount,
          note: state.note,
        );
      case SavingsOperationMode.reconcile:
        final delta = state.amount - state.currentBalance;
        if (delta.abs() < 1.0) return null;
        return SavingsLog(
          id: 'preview-log',
          userId: _bundle.loanConfig.userId,
          date: state.date,
          type: delta > 0 ? SavingsLogType.deposit : SavingsLogType.withdraw,
          amount: delta.abs(),
          note: state.note,
        );
    }
  }

  Future<bool> submit() async {
    if (state.mode != SavingsOperationMode.reconcile && state.amount <= 0) {
      emit(state.copyWith(errorMessage: 'Vui lòng nhập số tiền lớn hơn 0'));
      return false;
    }
    if (state.mode == SavingsOperationMode.reconcile &&
        (state.amount - state.currentBalance).abs() < 1.0) {
      emit(state.copyWith(errorMessage: 'Số dư mới trùng với số dư hiện tại'));
      return false;
    }

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    try {
      switch (state.mode) {
        case SavingsOperationMode.deposit:
          await _repository.addSavingsLog(
            SavingsLog(
              id: _uuid.v4(),
              userId: _bundle.loanConfig.userId,
              date: state.date,
              type: SavingsLogType.deposit,
              amount: state.amount,
              note: state.note.trim().isEmpty
                  ? 'Nạp thêm vào Quỹ để dành'
                  : state.note.trim(),
            ),
          );
        case SavingsOperationMode.withdraw:
          await _repository.addSavingsLog(
            SavingsLog(
              id: _uuid.v4(),
              userId: _bundle.loanConfig.userId,
              date: state.date,
              type: SavingsLogType.withdraw,
              amount: state.amount,
              note: state.note.trim().isEmpty
                  ? 'Rút bớt từ Quỹ để dành'
                  : state.note.trim(),
            ),
          );
        case SavingsOperationMode.reconcile:
          await _repository.reconcileSavingsBalance(
            currentBalance: state.currentBalance,
            targetBalance: state.amount,
            date: state.date,
            note: state.note.trim().isEmpty
                ? 'Điều chỉnh số dư quỹ thực tế'
                : state.note.trim(),
          );
      }
      emit(state.copyWith(isSubmitting: false, submitted: true));
      return true;
    } catch (error) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: 'Không thể cập nhật Quỹ: $error',
        ),
      );
      return false;
    }
  }
}
