import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/models.dart';

part 'savings_state.freezed.dart';

enum SavingsOperationMode { deposit, withdraw, reconcile }

@freezed
abstract class SavingsState with _$SavingsState {
  const factory SavingsState({
    @Default(SavingsOperationMode.deposit) SavingsOperationMode mode,
    @Default(0.0) double amount,
    required DateTime date,
    @Default('') String note,
    required double currentBalance,
    required int currentPayoffMonth,
    PayoffProjection? previewProjection,
    @Default(0) int previewMonthsDelta,
    @Default(0.0) double previewNewBalance,
    @Default(false) bool isSubmitting,
    @Default(false) bool submitted,
    String? errorMessage,
  }) = _SavingsState;
}
