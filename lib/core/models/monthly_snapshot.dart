import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_converters.dart';

part 'monthly_snapshot.freezed.dart';
part 'monthly_snapshot.g.dart';

/// Closed-month cashflow and balance snapshot (`YYYY-MM`).
@freezed
abstract class MonthlySnapshot with _$MonthlySnapshot {
  const factory MonthlySnapshot({
    required String id,
    required String userId,
    required String monthKey,
    @SafeDoubleConverter() required double actualCashIn,
    @SafeDoubleConverter() required double actualObligation,
    @SafeDoubleConverter() required double monthlySurplus,
    @SafeDoubleConverter() required double actualSavingsBalance,
    @SafeDoubleConverter() required double remainingDebt,
  }) = _MonthlySnapshot;

  factory MonthlySnapshot.fromJson(Map<String, dynamic> json) =>
      _$MonthlySnapshotFromJson(json);
}
