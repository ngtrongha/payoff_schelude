import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/models.dart';

part 'dashboard_state.freezed.dart';

@freezed
abstract class DashboardState with _$DashboardState {
  const factory DashboardState({
    @Default(true) bool isLoading,
    PayoffDataBundle? bundle,
    PayoffProjection? projection,
    String? errorMessage,
    @Default(false) bool isCloudSynced,
    @Default('Dữ liệu mẫu cục bộ') String syncStatusLabel,
  }) = _DashboardState;
}
