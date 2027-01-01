import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/models/models.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/hairline_card.dart';
import '../../../../core/widgets/status_dot.dart';
import '../../bloc/loan_config_bloc.dart';
import '../../bloc/loan_config_event.dart';

enum _ScheduleFilter { all, actual, projected }

class ScheduleTab extends StatefulWidget {
  const ScheduleTab({
    super.key,
    required this.projection,
    required this.userId,
  });

  final PayoffProjection projection;
  final String userId;

  @override
  State<ScheduleTab> createState() => _ScheduleTabState();
}

class _ScheduleTabState extends State<ScheduleTab> {
  _ScheduleFilter _filter = _ScheduleFilter.all;
  int? _expandedMonth;

  @override
  void initState() {
    super.initState();
    _expandedMonth = widget.projection.currentMonthIndex > 0
        ? widget.projection.currentMonthIndex
        : (widget.projection.monthlySchedule.isNotEmpty
              ? widget.projection.monthlySchedule.first.monthIndex
              : null);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final allItems = widget.projection.monthlySchedule;
    final actualCount = allItems.where((e) => e.isActual).length;
    final projectedCount = allItems.length - actualCount;

    final filtered = switch (_filter) {
      _ScheduleFilter.all => allItems,
      _ScheduleFilter.actual => allItems.where((e) => e.isActual).toList(),
      _ScheduleFilter.projected =>
        allItems.where((e) => !e.isActual).toList(),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _FilterChip(
                label: 'Tất cả (${allItems.length}T)',
                selected: _filter == _ScheduleFilter.all,
                onTap: () => setState(() => _filter = _ScheduleFilter.all),
              ),
              _FilterChip(
                label: 'Đã chốt (${actualCount}T)',
                selected: _filter == _ScheduleFilter.actual,
                onTap: () => setState(() => _filter = _ScheduleFilter.actual),
              ),
              _FilterChip(
                label: 'Dự phóng (${projectedCount}T)',
                selected: _filter == _ScheduleFilter.projected,
                onTap: () =>
                    setState(() => _filter = _ScheduleFilter.projected),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              StatusDot(isActual: true),
              SizedBox(width: 16),
              StatusDot(isActual: false),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            itemCount: filtered.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = filtered[index];
              final expanded = _expandedMonth == item.monthIndex;

              return InkWell(
                onTap: () => setState(() {
                  _expandedMonth = expanded ? null : item.monthIndex;
                }),
                borderRadius: BorderRadius.circular(16),
                child: HairlineCard(
                  backgroundColor: expanded ? palette.raised : palette.card,
                  leftAccentColor: item.isPayoffMonth ? palette.accent : null,
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.isPayoffMonth
                                      ? 'Kỳ ${item.monthIndex.toString().padLeft(2, '0')} · ${AppFormatters.formatShortMonthYear(item.date)} · Sạch nợ'
                                      : 'Kỳ ${item.monthIndex.toString().padLeft(2, '0')} · ${AppFormatters.formatShortMonthYear(item.date)}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: item.isPayoffMonth
                                        ? palette.accent
                                        : palette.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                StatusDot(isActual: item.isActual),
                              ],
                            ),
                          ),
                          if (!expanded) ...[
                            const SizedBox(width: 8),
                            Flexible(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'Quỹ: ${AppFormatters.formatVnd(item.lumpSumFundBalance)}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTypography.mono(
                                      context,
                                      fontSize: 12,
                                      color: item.isPayoffMonth
                                          ? palette.accent
                                          : palette.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Tất toán: ${AppFormatters.formatVnd(item.payoffAmountNeeded)}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTypography.mono(
                                      context,
                                      fontSize: 11,
                                      color: palette.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          const SizedBox(width: 6),
                          Icon(
                            expanded
                                ? LucideIcons.chevronUp
                                : LucideIcons.chevronDown,
                            size: 16,
                            color: palette.textMuted,
                          ),
                        ],
                      ),
                      if (expanded) ...[
                        const SizedBox(height: 12),
                        Divider(color: palette.hairline),
                        const SizedBox(height: 12),
                        _MetricPair(
                          leftLabel: 'Gốc NH',
                          leftValue: AppFormatters.formatVnd(
                            item.principalPayment,
                          ),
                          rightLabel: 'Lãi suất',
                          rightValue: AppFormatters.formatPercent(
                            item.appliedAnnualRate,
                            suffix: '%/năm',
                          ),
                        ),
                        const SizedBox(height: 10),
                        _MetricPair(
                          leftLabel: 'Tiền lãi',
                          leftValue: AppFormatters.formatVnd(
                            item.interestPayment,
                          ),
                          rightLabel: 'Góp thẻ',
                          rightValue: AppFormatters.formatVnd(
                            item.cardInstallmentPayment +
                                item.cardConversionFeePayment,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _MetricPair(
                          leftLabel: 'Chi phí xe',
                          leftValue: AppFormatters.formatVnd(
                            item.maintenanceCost +
                                item.bodyInsuranceCost +
                                item.extraRecurringCost,
                          ),
                          rightLabel: 'Để dành tháng',
                          rightValue: AppFormatters.formatVnd(
                            item.totalMonthlySavingsAdded,
                            includeSign: true,
                          ),
                          rightColor: item.totalMonthlySavingsAdded >= 0
                              ? palette.positive
                              : palette.negative,
                        ),
                        const SizedBox(height: 12),
                        Divider(color: palette.hairline),
                        const SizedBox(height: 10),
                        _MetricPair(
                          leftLabel: 'Tổng Quỹ lũy kế',
                          leftValue: AppFormatters.formatVnd(
                            item.lumpSumFundBalance,
                          ),
                          leftColor: item.isPayoffMonth ? palette.accent : null,
                          rightLabel: 'Cần tất toán 1 lần',
                          rightValue: AppFormatters.formatVnd(
                            item.payoffAmountNeeded,
                          ),
                        ),
                        if (item.isActual) ...[
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {
                                context.read<LoanConfigBloc>().add(
                                  LoanConfigEvent.closeMonthlySnapshot(
                                    item,
                                    widget.userId,
                                  ),
                                );
                              },
                              child: Text(
                                'Chốt số liệu tháng ${item.monthKey}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: palette.accent,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? palette.accent.withValues(alpha: 0.12)
              : palette.card,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? palette.accent : palette.hairline,
          ),
        ),
        child: Text(
          label,
          style: AppTypography.mono(
            context,
            fontSize: 11,
            color: selected ? palette.accent : palette.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _MetricPair extends StatelessWidget {
  const _MetricPair({
    required this.leftLabel,
    required this.leftValue,
    required this.rightLabel,
    required this.rightValue,
    this.leftColor,
    this.rightColor,
  });

  final String leftLabel;
  final String leftValue;
  final String rightLabel;
  final String rightValue;
  final Color? leftColor;
  final Color? rightColor;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(leftLabel, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 2),
              Text(
                leftValue,
                style: AppTypography.mono(
                  context,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: leftColor ?? palette.textPrimary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(rightLabel, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 2),
              Text(
                rightValue,
                style: AppTypography.mono(
                  context,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: rightColor ?? palette.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
