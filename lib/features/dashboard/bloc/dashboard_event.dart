import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/models.dart';

part 'dashboard_event.freezed.dart';

@freezed
sealed class DashboardEvent with _$DashboardEvent {
  const factory DashboardEvent.started() = _Started;
  const factory DashboardEvent.bundleUpdated(PayoffDataBundle? bundle) =
      _BundleUpdated;
  const factory DashboardEvent.refreshed() = _Refreshed;
  const factory DashboardEvent.deleteTransaction(String id) =
      _DeleteTransaction;
  const factory DashboardEvent.deleteSavingsLog(String id) = _DeleteSavingsLog;
  const factory DashboardEvent.deleteChargingLog(
    String id, {
    String? linkedTransactionId,
  }) = _DeleteChargingLog;
}
