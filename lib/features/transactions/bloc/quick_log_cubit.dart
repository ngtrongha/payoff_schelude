import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/default_seed_constants.dart';
import '../../../core/models/models.dart';
import '../../../core/repositories/payoff_repository.dart';
import 'quick_log_state.dart';

/// Handles sub-5-second ride-hailing income and operating expense logging.
class QuickLogCubit extends Cubit<QuickLogState> {
  QuickLogCubit({
    required this._repository,
    required this._userId,
    double taxRatePercent = DefaultSeedConstants.taxRatePercent,
    DateTime? initialDate,
  }) : super(
         QuickLogState(
           date: initialDate ?? DateTime.now(),
           taxRatePercent: taxRatePercent,
         ),
       );

  static const Uuid _uuid = Uuid();
  final PayoffRepository _repository;
  final String _userId;

  void setType(TransactionType type) {
    final defaultCategory = type == TransactionType.income
        ? DefaultSeedConstants.incomeCategories.first
        : DefaultSeedConstants.expenseCategories.first;
    emit(
      state.copyWith(
        type: type,
        category: defaultCategory,
        errorMessage: null,
      ),
    );
  }

  void setCategory(String category) {
    emit(state.copyWith(category: category, errorMessage: null));
  }

  void setAmount(double amount) {
    emit(
      state.copyWith(
        amount: amount < 0 ? 0.0 : amount,
        errorMessage: null,
      ),
    );
  }

  void addAmount(double delta) {
    setAmount(state.amount + delta);
  }

  void setDate(DateTime date) {
    emit(state.copyWith(date: DateTime(date.year, date.month, date.day)));
  }

  void setNote(String note) {
    emit(state.copyWith(note: note));
  }

  Future<bool> submit() async {
    if (state.amount <= 0) {
      emit(state.copyWith(errorMessage: 'Vui lòng nhập số tiền lớn hơn 0'));
      return false;
    }

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    try {
      await _repository.addTransaction(
        TransactionRecord(
          id: _uuid.v4(),
          userId: _userId,
          date: state.date,
          type: state.type,
          category: state.category,
          amount: state.amount,
          note: state.note.trim(),
        ),
      );
      emit(state.copyWith(isSubmitting: false, submitted: true));
      return true;
    } catch (error) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: 'Không thể lưu giao dịch: $error',
        ),
      );
      return false;
    }
  }
}
