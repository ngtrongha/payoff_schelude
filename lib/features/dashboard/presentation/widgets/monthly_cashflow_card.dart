import 'package:material_ui/material_ui.dart';

import '../../../../core/models/models.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/hairline_card.dart';

/// Monthly cashflow breakdown card: Net income, mandatory obligations, and
/// surplus auto-pushed to the Lump-Sum Savings Fund.
class MonthlyCashflowCard extends StatelessWidget {
  const MonthlyCashflowCard({
    super.key,
    required this.projection,
    required this.referenceDate,
    required this.hasActiveCard,
  });

  final PayoffProjection projection;
  final DateTime referenceDate;
  final bool hasActiveCard;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final monthLabel =
        '${referenceDate.month.toString().padLeft(2, '0')}/${referenceDate.year}';
    final surplus = projection.currentMonthExpectedSurplus;
    final surplusColor = surplus >= 0 ? palette.positive : palette.negative;

    return HairlineCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Dòng tiền tháng $monthLabel',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Thu ròng chạy xe',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                AppFormatters.formatVnd(projection.currentMonthCashIn),
                style: AppTypography.mono(
                  context,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nghĩa vụ bắt buộc',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hasActiveCard
                          ? 'VPBank · Thẻ góp · Nuôi xe'
                          : 'VPBank · Nuôi xe',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                AppFormatters.formatVnd(projection.currentMonthObligation),
                style: AppTypography.mono(
                  context,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: palette.hairline),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Tiền dư đẩy vào Quỹ',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: palette.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                AppFormatters.formatVnd(surplus, includeSign: true),
                style: AppTypography.mono(
                  context,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: surplusColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
