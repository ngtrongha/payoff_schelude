import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/engine/battery_charge_advisor.dart';
import '../../../../core/engine/free_charging_evaluator.dart';
import '../../../../core/models/models.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/hairline_card.dart';
import '../../../charging/presentation/free_charging_program_dialog.dart';
import '../../bloc/dashboard_bloc.dart';
import '../../bloc/dashboard_event.dart';

/// Dashboard card surfacing adaptive LFP charging advice and free charging promos.
class BatteryAdvisorCard extends StatefulWidget {
  const BatteryAdvisorCard({
    super.key,
    required this.chargingLogs,
    required this.referenceDate,
    required this.onLogCharge,
    this.freeChargingPrograms = const [],
    this.onProgramsChanged,
  });

  final List<ChargingLog> chargingLogs;
  final DateTime referenceDate;
  final VoidCallback onLogCharge;
  final List<FreeChargingProgram> freeChargingPrograms;
  final ValueChanged<List<FreeChargingProgram>>? onProgramsChanged;

  @override
  State<BatteryAdvisorCard> createState() => _BatteryAdvisorCardState();
}

class _BatteryAdvisorCardState extends State<BatteryAdvisorCard> {
  static const _advisor = BatteryChargeAdvisor();
  static const _promoEvaluator = FreeChargingEvaluator();
  bool _showHistory = false;

  Future<void> _addProgram() async {
    final created = await FreeChargingProgramDialog.show(context);
    if (created == null || !mounted) return;
    widget.onProgramsChanged?.call([...widget.freeChargingPrograms, created]);
  }

  Future<void> _editProgram(FreeChargingProgram existing) async {
    final updated = await FreeChargingProgramDialog.show(
      context,
      existing: existing,
    );
    if (updated == null || !mounted) return;
    final next = [
      for (final item in widget.freeChargingPrograms)
        item.id == updated.id ? updated : item,
    ];
    widget.onProgramsChanged?.call(next);
  }

  void _deleteProgram(FreeChargingProgram program) {
    final next =
        widget.freeChargingPrograms.where((e) => e.id != program.id).toList();
    widget.onProgramsChanged?.call(next);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final advice = _advisor.recommend(
      widget.chargingLogs,
      asOfDate: widget.referenceDate,
    );
    final promoOverview = _promoEvaluator.evaluate(
      widget.freeChargingPrograms,
      chargingLogs: widget.chargingLogs,
      now: widget.referenceDate,
    );

    final statusColor = switch (advice.status) {
      BatteryAdviceStatus.balanceNeeded => const Color(0xFFF59E0B),
      BatteryAdviceStatus.caution => palette.negative,
      BatteryAdviceStatus.optimal => palette.accent,
    };

    final lastSessionText = advice.lastSession == null
        ? 'Chưa có'
        : '${advice.lastSession!.startPercent}%→${advice.lastSession!.endPercent}%';
    final lastSessionType = advice.lastSession == null
        ? '—'
        : (advice.lastSession!.chargeType == ChargeType.ac ? 'Sạc AC' : 'Sạc DC');

    final recentLogs = [...widget.chargingLogs]
      ..sort((a, b) {
        final cmp = b.date.compareTo(a.date);
        if (cmp != 0) return cmp;
        final bt = b.createdAt;
        final at = a.createdAt;
        if (bt != null && at != null) return bt.compareTo(at);
        return 0;
      });
    final visibleHistory = recentLogs.take(5).toList();

    return HairlineCard(
      padding: const EdgeInsets.all(16),
      leftAccentColor: advice.status == BatteryAdviceStatus.balanceNeeded
          ? const Color(0xFFF59E0B)
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                LucideIcons.batteryCharging,
                size: 16,
                color: statusColor,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Gợi ý sạc chống chai pin',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (advice.careScore != null) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${advice.careScore}/100',
                    style: AppTypography.mono(
                      context,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: statusColor,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              InkWell(
                key: const Key('quick_charge_button'),
                onTap: widget.onLogCharge,
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: palette.raised,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: palette.hairline),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(LucideIcons.plus, size: 13, color: palette.accent),
                      const SizedBox(width: 4),
                      Text(
                        'Ghi sạc',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: palette.accent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: statusColor.withValues(alpha: 0.35),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      key: const Key('battery_recommended_target'),
                      '${advice.recommendedTargetPercent}%',
                      style: AppTypography.mono(
                        context,
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: statusColor,
                      ),
                    ),
                    Text(
                      'từ ≥${advice.recommendedMinPercent}%',
                      style: AppTypography.mono(
                        context,
                        fontSize: 11,
                        color: palette.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      advice.headline,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: palette.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      advice.summary,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (advice.preferredChargeType != null) ...[
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: palette.raised,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: palette.hairline),
                        ),
                        child: Text(
                          advice.preferredChargeType == ChargeType.ac
                              ? 'Ưu tiên sạc chậm AC'
                              : 'Có thể sạc nhanh DC',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: statusColor,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: palette.raised,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: palette.hairline),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _StatCell(
                    label: '7 ngày',
                    value: '${advice.weeklyChargeCount} lần',
                    sub: advice.weeklyDcCount > 0
                        ? '${advice.weeklyDcCount} DC'
                        : 'Êm pin',
                  ),
                ),
                Container(width: 1, height: 32, color: palette.hairline),
                Expanded(
                  child: _StatCell(
                    label: '30 ngày',
                    value: '${advice.monthlyChargeCount} lần',
                    sub: advice.monthlyChargeCount == 0
                        ? '—'
                        : 'DC ${(advice.monthlyDcRatio * 100).round()}%',
                  ),
                ),
                Container(width: 1, height: 32, color: palette.hairline),
                Expanded(
                  child: _StatCell(
                    label: 'Gần nhất',
                    value: lastSessionText,
                    sub: lastSessionType,
                  ),
                ),
              ],
            ),
          ),
          if (advice.reasons.isNotEmpty) ...[
            const SizedBox(height: 10),
            for (final reason in advice.reasons)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Container(
                        width: 4,
                        height: 4,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: statusColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        reason,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
          ],
          const SizedBox(height: 10),
          Divider(color: palette.hairline),
          const SizedBox(height: 8),
          _FreeChargingSection(
            overview: promoOverview,
            referenceDate: widget.referenceDate,
            onAdd: widget.onProgramsChanged == null ? null : _addProgram,
            onEdit: widget.onProgramsChanged == null ? null : _editProgram,
            onDelete: widget.onProgramsChanged == null ? null : _deleteProgram,
          ),
          if (visibleHistory.isNotEmpty) ...[
            const SizedBox(height: 6),
            InkWell(
              onTap: () => setState(() => _showHistory = !_showHistory),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _showHistory
                          ? 'Ẩn lịch sử sạc'
                          : 'Xem ${visibleHistory.length} phiên sạc gần nhất',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: palette.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      _showHistory
                          ? LucideIcons.chevronUp
                          : LucideIcons.chevronDown,
                      size: 14,
                      color: palette.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
            if (_showHistory) ...[
              const SizedBox(height: 4),
              for (var i = 0; i < visibleHistory.length; i++) ...[
                _HistoryRow(
                  log: visibleHistory[i],
                  onDelete: () => context.read<DashboardBloc>().add(
                    DashboardEvent.deleteChargingLog(
                      visibleHistory[i].id,
                      linkedTransactionId: visibleHistory[i].transactionId,
                    ),
                  ),
                ),
                if (i < visibleHistory.length - 1) Divider(color: palette.hairline),
              ],
            ],
          ],
        ],
      ),
    );
  }
}

class _FreeChargingSection extends StatelessWidget {
  const _FreeChargingSection({
    required this.overview,
    required this.referenceDate,
    this.onAdd,
    this.onEdit,
    this.onDelete,
  });

  final FreeChargingOverview overview;
  final DateTime referenceDate;
  final VoidCallback? onAdd;
  final ValueChanged<FreeChargingProgram>? onEdit;
  final ValueChanged<FreeChargingProgram>? onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(LucideIcons.ticket, size: 15, color: palette.accent),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                'Ưu đãi sạc miễn phí',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: palette.textPrimary,
                ),
              ),
            ),
            if (onAdd != null)
              InkWell(
                key: const Key('add_free_charging_program_button'),
                onTap: onAdd,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(LucideIcons.plus, size: 13, color: palette.accent),
                      const SizedBox(width: 3),
                      Text(
                        'Thêm',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: palette.accent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        if (!overview.hasAnyProgram)
          Text(
            'Theo dõi khung giờ, thứ áp dụng & hạn miễn phí trước khi đi sạc.',
            style: Theme.of(context).textTheme.bodySmall,
          )
        else ...[
          _LivePromoBanner(
            overview: overview,
            referenceDate: referenceDate,
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < overview.evaluations.length; i++) ...[
            _ProgramTile(
              eval: overview.evaluations[i],
              onEdit: onEdit == null
                  ? null
                  : () => onEdit!(overview.evaluations[i].program),
              onDelete: onDelete == null
                  ? null
                  : () => onDelete!(overview.evaluations[i].program),
            ),
            if (i < overview.evaluations.length - 1) const SizedBox(height: 6),
          ],
        ],
      ],
    );
  }
}

class _LivePromoBanner extends StatelessWidget {
  const _LivePromoBanner({
    required this.overview,
    required this.referenceDate,
  });

  final FreeChargingOverview overview;
  final DateTime referenceDate;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final active = overview.activeNow;
    final next = overview.nextUpcoming;

    if (active != null && active.timeRemainingInWindow != null) {
      final remaining = FreeChargingEvaluator.formatDurationShort(
        active.timeRemainingInWindow!,
      );
      final slotText = active.activeSlot?.formattedRange ?? '';
      return Container(
        key: const Key('free_charging_status_banner'),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: palette.positiveSurface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: palette.positive.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: palette.positive,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Đang miễn phí · ${active.program.name}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: palette.positive,
                    ),
                  ),
                  Text(
                    'Còn $remaining ($slotText)',
                    style: AppTypography.mono(
                      context,
                      fontSize: 11,
                      color: palette.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    if (next != null &&
        next.nextWindowStartsAt != null &&
        next.timeUntilNextWindow != null) {
      final dayShort = FreeChargingEvaluator.formatDayShort(
        next.nextWindowStartsAt!,
        referenceDate,
      );
      final slotText = next.nextSlot?.formattedRange ?? '';
      final waitText = FreeChargingEvaluator.formatDurationShort(
        next.timeUntilNextWindow!,
      );
      return Container(
        key: const Key('free_charging_status_banner'),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: palette.raised,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: palette.hairline),
        ),
        child: Row(
          children: [
            Icon(LucideIcons.clock, size: 14, color: palette.textSecondary),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Khung miễn phí kế tiếp: $dayShort $slotText',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: palette.textPrimary,
                    ),
                  ),
                  Text(
                    'Còn $waitText · ${next.program.name}',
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
        ),
      );
    }

    final hasQuotaExhausted = overview.evaluations.any(
      (e) => e.state == FreeChargingProgramState.quotaExhausted,
    );
    final hasExpired = overview.evaluations.any(
      (e) => e.state == FreeChargingProgramState.expired,
    );
    final message = hasQuotaExhausted
        ? 'Đã hết lượt sạc miễn phí trong tháng này.'
        : (hasExpired
              ? 'Các chương trình sạc miễn phí đã hết hạn.'
              : 'Chưa có chương trình sạc miễn phí đang bật.');

    return Container(
      key: const Key('free_charging_status_banner'),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: palette.raised,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: palette.hairline),
      ),
      child: Text(
        message,
        style: TextStyle(fontSize: 12, color: palette.textSecondary),
      ),
    );
  }
}

class _ProgramTile extends StatelessWidget {
  const _ProgramTile({
    required this.eval,
    this.onEdit,
    this.onDelete,
  });

  final ProgramEvaluation eval;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final p = eval.program;
    final slotsText = p.timeSlots.map((s) => s.formattedRange).join(' · ');
    final daysText = FreeChargingEvaluator.formatDaysOfWeek(p.daysOfWeek);
    final scopeText = FreeChargingEvaluator.formatScopeLabel(p.chargerScope);

    final (statusLabel, statusColor) = switch (eval.state) {
      FreeChargingProgramState.activeNow => ('Đang mở', palette.positive),
      FreeChargingProgramState.upcoming => ('Sắp tới', palette.accent),
      FreeChargingProgramState.quotaExhausted => (
        'Hết lượt',
        const Color(0xFFF59E0B),
      ),
      FreeChargingProgramState.expired => ('Hết hạn', palette.negative),
      FreeChargingProgramState.disabled => ('Đang tắt', palette.textMuted),
    };

    String? expiryLine;
    Color expiryColor = palette.textMuted;
    if (p.expiresAt != null) {
      final dateStr = AppFormatters.formatDate(p.expiresAt!);
      final days = eval.daysUntilExpiry ?? 0;
      if (days < 0) {
        expiryLine = 'Đã hết hạn $dateStr';
        expiryColor = palette.negative;
      } else if (days == 0) {
        expiryLine = 'Hết hạn hôm nay ($dateStr)';
        expiryColor = const Color(0xFFF59E0B);
      } else if (days <= 7) {
        expiryLine = 'HSD $dateStr (còn $days ngày)';
        expiryColor = const Color(0xFFF59E0B);
      } else {
        expiryLine = 'HSD $dateStr (còn $days ngày)';
      }
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 6, 8),
      decoration: BoxDecoration(
        color: palette.raised,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: eval.state == FreeChargingProgramState.activeNow
              ? palette.positive.withValues(alpha: 0.4)
              : palette.hairline,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 2,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      p.name,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: eval.state == FreeChargingProgramState.expired ||
                                eval.state == FreeChargingProgramState.disabled
                            ? palette.textMuted
                            : palette.textPrimary,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        statusLabel,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: statusColor,
                        ),
                      ),
                    ),
                    Text(
                      scopeText,
                      style: TextStyle(fontSize: 10, color: palette.textMuted),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  '$daysText · $slotsText',
                  style: AppTypography.mono(
                    context,
                    fontSize: 11,
                    color: palette.textSecondary,
                  ),
                ),
                if (expiryLine != null || p.monthlyFreeSessionLimit != null) ...[
                  const SizedBox(height: 2),
                  Wrap(
                    spacing: 10,
                    runSpacing: 2,
                    children: [
                      if (expiryLine != null)
                        Text(
                          expiryLine,
                          style: TextStyle(fontSize: 11, color: expiryColor),
                        ),
                      if (p.monthlyFreeSessionLimit != null)
                        Text(
                          'Lượt tháng: ${eval.usedFreeSessionsThisMonth}/${p.monthlyFreeSessionLimit}',
                          style: AppTypography.mono(
                            context,
                            fontSize: 11,
                            color: eval.remainingFreeSessionsThisMonth == 0
                                ? const Color(0xFFF59E0B)
                                : palette.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ],
                if (p.note.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    p.note,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ),
          if (onEdit != null)
            IconButton(
              onPressed: onEdit,
              icon: Icon(
                LucideIcons.pencil,
                size: 14,
                color: palette.textSecondary,
              ),
              tooltip: 'Sửa chương trình',
              constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
              padding: EdgeInsets.zero,
            ),
          if (onDelete != null)
            IconButton(
              onPressed: onDelete,
              icon: Icon(
                LucideIcons.trash2,
                size: 14,
                color: palette.textMuted,
              ),
              tooltip: 'Xóa chương trình',
              constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
              padding: EdgeInsets.zero,
            ),
        ],
      ),
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({
    required this.label,
    required this.value,
    required this.sub,
  });

  final String label;
  final String value;
  final String sub;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Column(
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 11, color: palette.textMuted),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.mono(
            context,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 1),
        Text(
          sub,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 11, color: palette.textSecondary),
        ),
      ],
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({required this.log, required this.onDelete});

  final ChargingLog log;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final typeLabel = log.chargeType == ChargeType.ac ? 'AC' : 'DC';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            log.chargeType == ChargeType.ac
                ? LucideIcons.plug
                : LucideIcons.zap,
            size: 14,
            color: palette.textSecondary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${log.startPercent}% → ${log.endPercent}% · $typeLabel',
                  style: AppTypography.mono(
                    context,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  log.note.isEmpty
                      ? AppFormatters.formatDate(log.date)
                      : '${AppFormatters.formatDate(log.date)} · ${log.note}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Text(
            log.cost > 0 ? AppFormatters.formatVnd(log.cost) : '0 ₫',
            style: AppTypography.mono(
              context,
              fontSize: 12,
              color: log.cost > 0 ? palette.textPrimary : palette.positive,
            ),
          ),
          IconButton(
            onPressed: onDelete,
            icon: Icon(LucideIcons.trash2, size: 14, color: palette.textMuted),
            tooltip: 'Xóa phiên sạc',
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}
