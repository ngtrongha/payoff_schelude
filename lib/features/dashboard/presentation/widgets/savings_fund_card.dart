import 'package:material_ui/material_ui.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/models/models.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/hairline_card.dart';
import '../../../../core/widgets/status_dot.dart';

/// Lump-sum Savings Fund card displaying real saved balance, gap to payoff,
/// completion progress, and one-handed deposit / withdraw / reconcile actions.
class SavingsFundCard extends StatelessWidget {
  const SavingsFundCard({
    super.key,
    required this.projection,
    required this.onDeposit,
    required this.onWithdraw,
    required this.onReconcile,
  });

  final PayoffProjection projection;
  final VoidCallback onDeposit;
  final VoidCallback onWithdraw;
  final VoidCallback onReconcile;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final progress = projection.progressPercent.clamp(0.0, 1.0);
    final progressPctText = AppFormatters.formatPercent(progress * 100);

    return HairlineCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Quỹ để dành thanh toán 1 lần',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              const StatusDot(isActual: true),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            AppFormatters.formatVnd(projection.currentSavingsBalance),
            key: const Key('current_savings_balance'),
            style: AppTypography.mono(
              context,
              fontSize: 28,
              fontWeight: FontWeight.w600,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: palette.raised,
              valueColor: AlwaysStoppedAnimation<Color>(palette.accent),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Còn thiếu để tất toán ngay',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      AppFormatters.formatVnd(
                        projection.remainingNeededForPayoff,
                      ),
                      style: AppTypography.mono(
                        context,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Hoàn thành',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    progressPctText,
                    style: AppTypography.mono(
                      context,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: palette.accent,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 44,
                  child: FilledButton.icon(
                    key: const Key('deposit_quick_button'),
                    style: FilledButton.styleFrom(
                      backgroundColor: palette.accent,
                      foregroundColor: palette.onAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: onDeposit,
                    icon: const Icon(LucideIcons.plus, size: 16),
                    label: const Text(
                      'Nạp thêm',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SizedBox(
                  height: 44,
                  child: OutlinedButton.icon(
                    key: const Key('withdraw_quick_button'),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: palette.raised,
                      foregroundColor: palette.textPrimary,
                      side: BorderSide(color: palette.hairline),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: onWithdraw,
                    icon: const Icon(LucideIcons.minus, size: 16),
                    label: const Text(
                      'Rút bớt',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Center(
            child: TextButton(
              key: const Key('reconcile_quick_button'),
              onPressed: onReconcile,
              style: TextButton.styleFrom(
                minimumSize: const Size(44, 36),
                foregroundColor: palette.textSecondary,
              ),
              child: const Text(
                'Điều chỉnh số dư thực tế',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
