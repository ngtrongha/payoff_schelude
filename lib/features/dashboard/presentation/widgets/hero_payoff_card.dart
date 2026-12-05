import 'package:material_ui/material_ui.dart';

import '../../../../core/models/models.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/hairline_card.dart';

/// Hero Payoff Card highlighting estimated lump-sum payoff date & plan delta.
class HeroPayoffCard extends StatelessWidget {
  const HeroPayoffCard({
    super.key,
    required this.projection,
    required this.termMonths,
  });

  final PayoffProjection projection;
  final int termMonths;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final delta = projection.monthsSavedOrDelayed;

    final Color badgeTextColor;
    final Color badgeBgColor;
    final String badgeText;

    if (delta > 0) {
      badgeTextColor = palette.positive;
      badgeBgColor = palette.positiveSurface;
      badgeText = 'Sớm hơn $delta tháng so với kế hoạch gốc';
    } else if (delta < 0) {
      badgeTextColor = palette.negative;
      badgeBgColor = palette.negativeSurface;
      badgeText = 'Chậm thêm ${delta.abs()} tháng so với kế hoạch gốc';
    } else {
      badgeTextColor = palette.textSecondary;
      badgeBgColor = palette.raised;
      badgeText = 'Đúng theo kế hoạch gốc';
    }

    return HairlineCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ngày dự kiến thanh toán 1 lần',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          Text(
            AppFormatters.formatMonthYear(projection.estimatedPayoffDate),
            key: const Key('hero_payoff_date'),
            style: AppTypography.mono(
              context,
              fontSize: 32,
              fontWeight: FontWeight.w600,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: badgeBgColor,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              badgeText,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: badgeTextColor,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Rút ngắn ${projection.monthsSavedVsTerm} tháng so với kỳ hạn $termMonths tháng (Kỳ ${projection.estimatedPayoffMonth})',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
