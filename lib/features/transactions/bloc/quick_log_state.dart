import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/models.dart';

part 'quick_log_state.freezed.dart';

@freezed
abstract class QuickLogState with _$QuickLogState {
  const QuickLogState._();

  const factory QuickLogState({
    @Default(TransactionType.income) TransactionType type,
    @Default('Xanh SM Platform') String category,
    @Default(0.0) double amount,
    required DateTime date,
    @Default('') String note,
    @Default(4.5) double taxRatePercent,
    @Default(false) bool isSubmitting,
    @Default(false) bool submitted,
    String? errorMessage,
  }) = _QuickLogState;

  double get estimatedTax =>
      type == TransactionType.income ? amount * (taxRatePercent / 100.0) : 0.0;

  double get estimatedNetImpact =>
      type == TransactionType.income ? amount - estimatedTax : -amount;
}
