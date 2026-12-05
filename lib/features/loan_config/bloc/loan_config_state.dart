import 'package:freezed_annotation/freezed_annotation.dart';

part 'loan_config_state.freezed.dart';

@freezed
abstract class LoanConfigState with _$LoanConfigState {
  const factory LoanConfigState({
    @Default(false) bool isSaving,
    String? successMessage,
    String? errorMessage,
  }) = _LoanConfigState;
}
