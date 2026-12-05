import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/models.dart';

part 'dashboard_state.freezed.dart';

@freezed
abstract class DashboardState with _$DashboardState {
  const factory DashboardState({
    @Default(true) bool isLoading,
    @Default(false) bool needsLoanSetup,
    PayoffDataBundle? bundle,
    PayoffProjection? projection,
    String? errorMessage,
  }) = _DashboardState;
}
