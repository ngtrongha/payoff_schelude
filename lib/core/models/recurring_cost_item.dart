import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_converters.dart';

part 'recurring_cost_item.freezed.dart';
part 'recurring_cost_item.g.dart';

enum CostFrequency { monthly, yearly }

/// Fixed recurring vehicle cost billed monthly or yearly (e.g. đăng kiểm, phí đường bộ).
@freezed
abstract class RecurringCostItem with _$RecurringCostItem {
  const RecurringCostItem._();

  const factory RecurringCostItem({
    required String id,
    required String name,
    @SafeDoubleConverter() required double amount,
    @Default(CostFrequency.yearly) CostFrequency frequency,
    @Default(1) int startMonth,
  }) = _RecurringCostItem;

  factory RecurringCostItem.fromJson(Map<String, dynamic> json) =>
      _$RecurringCostItemFromJson(json);

  double get monthlyEquivalent =>
      frequency == CostFrequency.yearly ? amount / 12.0 : amount;
}
