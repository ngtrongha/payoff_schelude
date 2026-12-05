import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_converters.dart';

part 'prepayment_fee_rule.freezed.dart';
part 'prepayment_fee_rule.g.dart';

/// Early prepayment penalty fee percentage for a given month range.
@freezed
abstract class PrepaymentFeeRule with _$PrepaymentFeeRule {
  const PrepaymentFeeRule._();

  const factory PrepaymentFeeRule({
    required int fromMonth,
    required int toMonth,
    @SafeDoubleConverter() required double feePercent,
  }) = _PrepaymentFeeRule;

  factory PrepaymentFeeRule.fromJson(Map<String, dynamic> json) =>
      _$PrepaymentFeeRuleFromJson(json);

  bool matchesMonth(int month) => month >= fromMonth && month <= toMonth;

  static List<PrepaymentFeeRule> defaultVpBankRules() => const [
    PrepaymentFeeRule(fromMonth: 1, toMonth: 12, feePercent: 3.0),
    PrepaymentFeeRule(fromMonth: 13, toMonth: 24, feePercent: 2.0),
    PrepaymentFeeRule(fromMonth: 25, toMonth: 36, feePercent: 1.0),
    PrepaymentFeeRule(fromMonth: 37, toMonth: 96, feePercent: 0.0),
  ];
}
