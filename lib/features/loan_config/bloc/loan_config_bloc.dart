import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../../core/models/models.dart';
import '../../../core/repositories/payoff_repository.dart';
import 'loan_config_event.dart';
import 'loan_config_state.dart';

/// BLoC handling loan configuration, floating interest rate milestones CRUD,
/// card installments, monthly snapshot closing, and simulator goal application.
class LoanConfigBloc extends Bloc<LoanConfigEvent, LoanConfigState> {
  LoanConfigBloc({required this._repository})
    : super(const LoanConfigState()) {
    on<LoanConfigEvent>(_onEvent);
  }

  static const Uuid _uuid = Uuid();
  final PayoffRepository _repository;

  Future<void> _onEvent(
    LoanConfigEvent event,
    Emitter<LoanConfigState> emit,
  ) async {
    await event.when(
      updateLoanConfig: (config) => _run(
        emit,
        () => _repository.updateLoanConfig(config),
        'Đã lưu cấu hình khoản vay',
      ),
      saveInterestRate: (rate) => _run(
        emit,
        () => _repository.upsertInterestRate(rate),
        'Đã cập nhật mốc lãi suất thả nổi',
      ),
      deleteInterestRate: (id) => _run(
        emit,
        () => _repository.deleteInterestRate(id),
        'Đã xóa mốc lãi suất',
      ),
      saveCardInstallment: (card) => _run(
        emit,
        () => _repository.upsertCardInstallment(card),
        'Đã lưu thẻ trả góp',
      ),
      deleteCardInstallment: (id) => _run(
        emit,
        () => _repository.deleteCardInstallment(id),
        'Đã xóa thẻ trả góp',
      ),
      closeMonthlySnapshot: (item, userId) => _run(
        emit,
        () => _repository.upsertMonthlySnapshot(
          MonthlySnapshot(
            id: _uuid.v4(),
            userId: userId,
            monthKey: item.monthKey,
            actualCashIn: item.cashIn,
            actualObligation: item.totalRequiredPayment,
            monthlySurplus: item.monthlySurplus,
            actualSavingsBalance: item.lumpSumFundBalance,
            remainingDebt: item.remainingDebt,
          ),
        ),
        'Đã chốt số liệu tháng ${item.monthKey}',
      ),
      applySimulatorGoal: (bundle, params, date) => _run(emit, () async {
        final targetSavingsRate = params.savingsInterestRateOverride;
        if (targetSavingsRate != null &&
            (targetSavingsRate - bundle.loanConfig.savingsInterestRate).abs() >
                0.001) {
          await _repository.updateLoanConfig(
            bundle.loanConfig.copyWith(savingsInterestRate: targetSavingsRate),
          );
        }
        if (params.oneTimeLumpSumDeposit > 0) {
          await _repository.addSavingsLog(
            SavingsLog(
              id: _uuid.v4(),
              userId: bundle.loanConfig.userId,
              date: DateTime(date.year, date.month, date.day),
              type: SavingsLogType.deposit,
              amount: params.oneTimeLumpSumDeposit,
              note: 'Áp dụng nạp 1 cục từ Mô phỏng',
            ),
          );
        }
      }, 'Đã áp dụng thiết lập vào Quỹ thực tế'),
      clearFeedback: () async =>
          emit(state.copyWith(successMessage: null, errorMessage: null)),
    );
  }

  Future<void> _run(
    Emitter<LoanConfigState> emit,
    Future<void> Function() action,
    String successMessage,
  ) async {
    emit(state.copyWith(isSaving: true, successMessage: null, errorMessage: null));
    try {
      await action();
      emit(state.copyWith(isSaving: false, successMessage: successMessage));
    } catch (error) {
      emit(state.copyWith(isSaving: false, errorMessage: error.toString()));
    }
  }
}
