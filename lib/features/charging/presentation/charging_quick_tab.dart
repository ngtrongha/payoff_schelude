import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/engine/battery_charge_advisor.dart';
import '../../../core/engine/free_charging_evaluator.dart';
import '../../../core/models/charging_log.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../bloc/charging_log_cubit.dart';
import '../bloc/charging_log_state.dart';

/// Quick EV charging session logger with adaptive charge target recommendation.
class ChargingQuickTab extends StatefulWidget {
  const ChargingQuickTab({
    super.key,
    required this.advice,
    this.freeChargingOverview = const FreeChargingOverview(),
  });

  final BatteryChargeAdvice advice;
  final FreeChargingOverview freeChargingOverview;

  @override
  State<ChargingQuickTab> createState() => _ChargingQuickTabState();
}

class _ChargingQuickTabState extends State<ChargingQuickTab> {
  final TextEditingController _costController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _costController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _syncCostController(double amount) {
    final text = amount <= 0 ? '' : amount.round().toString();
    if (_costController.text != text) {
      _costController.value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final advice = widget.advice;

    return BlocConsumer<ChargingLogCubit, ChargingLogState>(
      listenWhen: (prev, curr) => prev.submitted != curr.submitted,
      listener: (context, state) {
        if (state.submitted && context.mounted) {
          Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) {
        final cubit = context.read<ChargingLogCubit>();
        final bannerColor = switch (advice.status) {
          BatteryAdviceStatus.balanceNeeded => const Color(0xFFF59E0B),
          BatteryAdviceStatus.caution => palette.negative,
          BatteryAdviceStatus.optimal => palette.accent,
        };

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: bannerColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: bannerColor.withValues(alpha: 0.35)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    advice.status == BatteryAdviceStatus.balanceNeeded
                        ? LucideIcons.batteryCharging
                        : LucideIcons.sparkles,
                    size: 16,
                    color: bannerColor,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          advice.headline,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: palette.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          advice.summary,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: () => cubit.applyRecommendedTarget(
                      advice.recommendedTargetPercent,
                      advice.preferredChargeType,
                    ),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: bannerColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${advice.recommendedTargetPercent}%',
                        style: AppTypography.mono(
                          context,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: advice.status == BatteryAdviceStatus.optimal
                              ? palette.onAccent
                              : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (widget.freeChargingOverview.hasAnyProgram) ...[
              const SizedBox(height: 8),
              _QuickPromoStrip(overview: widget.freeChargingOverview),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _ChargeTypeButton(
                    icon: LucideIcons.zap,
                    label: 'Sạc nhanh DC',
                    selected: state.chargeType == ChargeType.dc,
                    onTap: () => cubit.setChargeType(ChargeType.dc),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ChargeTypeButton(
                    icon: LucideIcons.plug,
                    label: 'Sạc chậm AC',
                    selected: state.chargeType == ChargeType.ac,
                    onTap: () => cubit.setChargeType(ChargeType.ac),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
              decoration: BoxDecoration(
                color: palette.raised,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: palette.hairline),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Mức pin trước → sau sạc',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      Text(
                        '+${state.addedPercent}%',
                        style: AppTypography.mono(
                          context,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: palette.accent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${state.startPercent}% → ${state.endPercent}%',
                    style: AppTypography.mono(
                      context,
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: palette.accent,
                      inactiveTrackColor: palette.hairline,
                      thumbColor: palette.accent,
                      overlayColor: palette.accent.withValues(alpha: 0.16),
                    ),
                    child: RangeSlider(
                      values: RangeValues(
                        state.startPercent.toDouble(),
                        state.endPercent.toDouble(),
                      ),
                      min: 0,
                      max: 100,
                      divisions: 20,
                      labels: RangeLabels(
                        '${state.startPercent}%',
                        '${state.endPercent}%',
                      ),
                      onChanged: (values) => cubit.setRange(
                        values.start.round(),
                        values.end.round(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final target in const [70, 75, 80, 85, 90, 100])
                        _TargetChip(
                          label: '$target%',
                          selected: state.endPercent == target,
                          recommended:
                              advice.recommendedTargetPercent == target,
                          onTap: () => cubit.setEndPercent(target),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: palette.raised,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: palette.hairline),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Chi phí sạc (0₫ nếu miễn phí V-Green)',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          key: const Key('charging_cost_field'),
                          controller: _costController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          style: AppTypography.mono(
                            context,
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: InputDecoration(
                            hintText: '0 (Miễn phí)',
                            hintStyle: AppTypography.mono(
                              context,
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: palette.textMuted,
                            ),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            filled: false,
                            contentPadding: EdgeInsets.zero,
                          ),
                          onChanged: (value) {
                            cubit.setCost(double.tryParse(value) ?? 0.0);
                          },
                        ),
                      ),
                      Text(
                        '₫',
                        style: AppTypography.mono(
                          context,
                          fontSize: 18,
                          color: palette.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _QuickCostChip(
                          label: 'Miễn phí',
                          onTap: () {
                            cubit.setCost(0);
                            _syncCostController(0);
                          },
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _QuickCostChip(
                          label: '+50k',
                          onTap: () {
                            final next = state.cost + 50000;
                            cubit.setCost(next);
                            _syncCostController(next);
                          },
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _QuickCostChip(
                          label: '+100k',
                          onTap: () {
                            final next = state.cost + 100000;
                            cubit.setCost(next);
                            _syncCostController(next);
                          },
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _QuickCostChip(
                          label: '+150k',
                          onTap: () {
                            final next = state.cost + 150000;
                            cubit.setCost(next);
                            _syncCostController(next);
                          },
                        ),
                      ),
                    ],
                  ),
                  if (state.cost > 0) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Tự động ghi thêm khoản chi "Sạc điện" ${AppFormatters.formatVnd(state.cost)} vào dòng tiền.',
                      style: TextStyle(
                        fontSize: 11,
                        color: palette.accent,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                InkWell(
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: state.date,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2040),
                    );
                    if (picked != null) cubit.setDate(picked);
                  },
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    height: 44,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: palette.raised,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: palette.hairline),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          LucideIcons.calendar,
                          size: 16,
                          color: palette.textSecondary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          AppFormatters.formatDate(state.date),
                          style: AppTypography.mono(context, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: TextField(
                      controller: _noteController,
                      style: const TextStyle(fontSize: 13),
                      decoration: const InputDecoration(
                        hintText: 'Trạm sạc / ghi chú',
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                      onChanged: cubit.setNote,
                    ),
                  ),
                ),
              ],
            ),
            if (state.errorMessage != null) ...[
              const SizedBox(height: 8),
              Text(
                state.errorMessage!,
                style: TextStyle(fontSize: 12, color: palette.negative),
              ),
            ],
            const SizedBox(height: 16),
            SizedBox(
              height: 48,
              child: FilledButton(
                key: const Key('save_charging_button'),
                style: FilledButton.styleFrom(
                  backgroundColor: palette.accent,
                  foregroundColor: palette.onAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: state.isSubmitting ? null : cubit.submit,
                child: state.isSubmitting
                    ? SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: palette.onAccent,
                        ),
                      )
                    : const Text(
                        'Lưu phiên sạc',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _QuickPromoStrip extends StatelessWidget {
  const _QuickPromoStrip({required this.overview});

  final FreeChargingOverview overview;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final active = overview.activeNow;
    final next = overview.nextUpcoming;
    final now = DateTime.now();

    final (IconData icon, Color color, String text) = switch ((active, next)) {
      (final a?, _) => (
        LucideIcons.ticket,
        palette.positive,
        'Đang miễn phí (${a.program.name}) · Còn ${FreeChargingEvaluator.formatDurationShort(a.timeRemainingInWindow ?? Duration.zero)}${a.remainingFreeSessionsThisMonth != null ? ' · còn ${a.remainingFreeSessionsThisMonth} lượt/T' : ''}',
      ),
      (null, final n?) => (
        LucideIcons.clock,
        palette.textSecondary,
        'Khung miễn phí tiếp theo: ${FreeChargingEvaluator.formatDayShort(n.nextWindowStartsAt!, now)} ${n.nextSlot?.formattedRange ?? ''} (còn ${FreeChargingEvaluator.formatDurationShort(n.timeUntilNextWindow ?? Duration.zero)})',
      ),
      _ => (
        LucideIcons.ticket,
        const Color(0xFFF59E0B),
        'Chưa có khung sạc miễn phí khả dụng (hết hạn / hết lượt / đang tắt)',
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: active != null ? palette.positiveSurface : palette.raised,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: active != null
              ? palette.positive.withValues(alpha: 0.35)
              : palette.hairline,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChargeTypeButton extends StatelessWidget {
  const _ChargeTypeButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: selected
              ? palette.accent.withValues(alpha: 0.12)
              : palette.raised,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? palette.accent : palette.hairline,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: selected ? palette.accent : palette.textSecondary,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: selected ? palette.accent : palette.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TargetChip extends StatelessWidget {
  const _TargetChip({
    required this.label,
    required this.selected,
    required this.recommended,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool recommended;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        constraints: const BoxConstraints(minWidth: 46, minHeight: 34),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? palette.accent.withValues(alpha: 0.16)
              : palette.card,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected || recommended ? palette.accent : palette.hairline,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          recommended ? '$label ★' : label,
          style: AppTypography.mono(
            context,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected || recommended
                ? palette.accent
                : palette.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _QuickCostChip extends StatelessWidget {
  const _QuickCostChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: palette.card,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: palette.hairline),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.mono(
            context,
            fontSize: 12,
            color: palette.textPrimary,
          ),
        ),
      ),
    );
  }
}
