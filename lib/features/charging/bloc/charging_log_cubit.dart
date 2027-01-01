import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../../core/models/charging_log.dart';
import '../../../core/repositories/payoff_repository.dart';
import 'charging_log_state.dart';

/// Handles logging EV charging sessions with optional linked expense creation.
class ChargingLogCubit extends Cubit<ChargingLogState> {
  ChargingLogCubit({
    required this._repository,
    required this._userId,
    int initialEndPercent = 80,
    ChargeType initialChargeType = ChargeType.dc,
    DateTime? initialDate,
  }) : super(
         ChargingLogState(
           endPercent: initialEndPercent.clamp(5, 100),
           chargeType: initialChargeType,
           date: _dateOnly(initialDate ?? DateTime.now()),
         ),
       );

  static const Uuid _uuid = Uuid();
  final PayoffRepository _repository;
  final String _userId;

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  void setStartPercent(int value) {
    emit(
      state.copyWith(
        startPercent: value.clamp(0, 100),
        errorMessage: null,
      ),
    );
  }

  void setEndPercent(int value) {
    emit(
      state.copyWith(
        endPercent: value.clamp(0, 100),
        errorMessage: null,
      ),
    );
  }

  void setRange(int start, int end) {
    emit(
      state.copyWith(
        startPercent: start.clamp(0, 100),
        endPercent: end.clamp(0, 100),
        errorMessage: null,
      ),
    );
  }

  void setChargeType(ChargeType type) {
    emit(state.copyWith(chargeType: type, errorMessage: null));
  }

  void setCost(double value) {
    emit(state.copyWith(cost: value < 0 ? 0.0 : value, errorMessage: null));
  }

  void addCost(double delta) => setCost(state.cost + delta);

  void setDate(DateTime date) {
    emit(state.copyWith(date: _dateOnly(date)));
  }

  void setNote(String note) {
    emit(state.copyWith(note: note));
  }

  void applyRecommendedTarget(int target, ChargeType? preferredType) {
    final clampedTarget = target.clamp(5, 100);
    final adjustedStart = state.startPercent >= clampedTarget
        ? (clampedTarget - 20).clamp(0, clampedTarget - 5)
        : state.startPercent;
    emit(
      state.copyWith(
        startPercent: adjustedStart,
        endPercent: clampedTarget,
        chargeType: preferredType ?? state.chargeType,
        errorMessage: null,
      ),
    );
  }

  Future<bool> submit() async {
    if (state.endPercent <= state.startPercent) {
      emit(
        state.copyWith(errorMessage: 'Pin sau sạc phải lớn hơn pin trước sạc'),
      );
      return false;
    }
    if (state.cost < 0) {
      emit(state.copyWith(errorMessage: 'Chi phí sạc không hợp lệ'));
      return false;
    }

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    try {
      await _repository.addChargingLog(
        ChargingLog(
          id: _uuid.v4(),
          userId: _userId,
          date: state.date,
          startPercent: state.startPercent,
          endPercent: state.endPercent,
          chargeType: state.chargeType,
          cost: state.cost,
          note: state.note.trim(),
          createdAt: DateTime.now().toUtc(),
        ),
      );
      emit(state.copyWith(isSubmitting: false, submitted: true));
      return true;
    } catch (error) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: 'Không thể lưu phiên sạc: $error',
        ),
      );
      return false;
    }
  }
}
