import 'package:freezed_annotation/freezed_annotation.dart';

import '../constants/default_seed_constants.dart';
import 'json_converters.dart';

part 'interest_rate_schedule.freezed.dart';
part 'interest_rate_schedule.g.dart';

/// Floating interest rate milestone effective from [effectiveMonth].
@freezed
abstract class InterestRateSchedule with _$InterestRateSchedule {
  const InterestRateSchedule._();

  const factory InterestRateSchedule({
    required String id,
    required String loanConfigId,
    required String userId,
    required int effectiveMonth,
    @NullableDateOnlyConverter() DateTime? effectiveDate,
    @SafeDoubleConverter() required double annualRate,
    @Default('') String note,
  }) = _InterestRateSchedule;

  factory InterestRateSchedule.fromJson(Map<String, dynamic> json) =>
      _$InterestRateScheduleFromJson(json);

  static List<InterestRateSchedule> defaultSchedules({
    required String loanConfigId,
    String userId = 'local-user',
  }) => [
    InterestRateSchedule(
      id: 'default-rate-1',
      loanConfigId: loanConfigId,
      userId: userId,
      effectiveMonth: 1,
      annualRate: DefaultSeedConstants.year1AnnualRate,
      note: 'Ưu đãi năm 1 VPBank',
    ),
    InterestRateSchedule(
      id: 'default-rate-13',
      loanConfigId: loanConfigId,
      userId: userId,
      effectiveMonth: 13,
      annualRate: DefaultSeedConstants.year2PlusAnnualRate,
      note: 'Thả nổi dự kiến từ năm 2',
    ),
  ];
}
