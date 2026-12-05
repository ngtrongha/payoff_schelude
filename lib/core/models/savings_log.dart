import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_converters.dart';

part 'savings_log.freezed.dart';
part 'savings_log.g.dart';

enum SavingsLogType {
  deposit,
  withdraw,
  @JsonValue('monthly_surplus')
  monthlySurplus,
}

/// Actual deposit, withdrawal, or monthly surplus entry for the Lump-Sum Payoff Fund.
@freezed
abstract class SavingsLog with _$SavingsLog {
  const factory SavingsLog({
    required String id,
    required String userId,
    @DateOnlyConverter() required DateTime date,
    required SavingsLogType type,
    @SafeDoubleConverter() required double amount,
    @Default('') String note,
  }) = _SavingsLog;

  factory SavingsLog.fromJson(Map<String, dynamic> json) =>
      _$SavingsLogFromJson(json);
}
