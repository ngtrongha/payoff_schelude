import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/models/models.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/hairline_card.dart';

/// Two-line convergence chart: Remaining payoff debt (descending grey) vs.
/// Lump-Sum Savings Fund (ascending EV Emerald), marking the intersection month.
class ConvergenceChartCard extends StatelessWidget {
  const ConvergenceChartCard({super.key, required this.projection});

  final PayoffProjection projection;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final items = projection.monthlySchedule;
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    final debtSpots = <FlSpot>[];
    final savingsSpots = <FlSpot>[];
    double maxY = 0;

    for (final item in items) {
      final x = item.monthIndex.toDouble();
      debtSpots.add(FlSpot(x, item.payoffAmountNeeded));
      savingsSpots.add(FlSpot(x, item.lumpSumFundBalance));
      maxY = math.max(
        maxY,
        math.max(item.payoffAmountNeeded, item.lumpSumFundBalance),
      );
    }

    final minX = items.first.monthIndex.toDouble();
    final maxX = math.max(minX + 1, items.last.monthIndex.toDouble());
    final payoffItem = items.cast<MonthlyScheduleItem?>().firstWhere(
      (e) => e!.isPayoffMonth,
      orElse: () => null,
    );
    final paddedMaxY = maxY <= 0 ? 100000000.0 : maxY * 1.12;
    final minY = savingsSpots.fold<double>(
      0.0,
      (prev, s) => math.min(prev, s.y),
    );
    final adjustedMinY = minY < 0 ? minY * 1.15 : 0.0;

    return HairlineCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                Text(
                  'Lộ trình sạch nợ',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: palette.raised,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: palette.hairline),
                  ),
                  child: Text(
                    'Sạch nợ · ${AppFormatters.formatShortMonthYear(projection.estimatedPayoffDate)}',
                    style: AppTypography.mono(
                      context,
                      fontSize: 11,
                      color: palette.accent,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 16,
            runSpacing: 6,
            children: [
              _LegendItem(
                color: palette.textSecondary,
                label: 'Dư nợ tất toán',
              ),
              _LegendItem(color: palette.accent, label: 'Quỹ để dành'),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 210,
            child: LineChart(
              LineChartData(
                minX: minX,
                maxX: maxX,
                minY: adjustedMinY,
                maxY: paddedMaxY,
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: (paddedMaxY - adjustedMinY) / 4,
                  getDrawingHorizontalLine: (_) =>
                      FlLine(color: palette.hairline, strokeWidth: 1),
                ),
                borderData: FlBorderData(show: false),
                extraLinesData: payoffItem == null
                    ? const ExtraLinesData()
                    : ExtraLinesData(
                        verticalLines: [
                          VerticalLine(
                            x: payoffItem.monthIndex.toDouble(),
                            color: palette.accent.withValues(alpha: 0.7),
                            strokeWidth: 1.2,
                            dashArray: const [4, 4],
                          ),
                        ],
                      ),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 48,
                      interval: (paddedMaxY - adjustedMinY) / 3,
                      getTitlesWidget: (value, meta) {
                        if (value < 0) return const SizedBox.shrink();
                        return Text(
                          AppFormatters.formatVndCompact(value),
                          style: AppTypography.mono(
                            context,
                            fontSize: 10,
                            color: palette.textMuted,
                          ),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 24,
                      interval: math.max(1, ((maxX - minX) / 4).roundToDouble()),
                      getTitlesWidget: (value, meta) {
                        final idx = value.round();
                        final match = items.cast<MonthlyScheduleItem?>().firstWhere(
                          (e) => e!.monthIndex == idx,
                          orElse: () => null,
                        );
                        if (match == null) return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            'T${match.date.month}/${match.date.year.toString().substring(2)}',
                            style: AppTypography.mono(
                              context,
                              fontSize: 10,
                              color: match.isPayoffMonth
                                  ? palette.accent
                                  : palette.textMuted,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                lineTouchData: LineTouchData(
                  handleBuiltInTouches: true,
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipColor: (_) => palette.raised,
                    tooltipBorder: BorderSide(color: palette.hairline),
                    getTooltipItems: (touchedSpots) {
                      return touchedSpots.map((spot) {
                        final item = items.firstWhere(
                          (e) => e.monthIndex == spot.x.round(),
                          orElse: () => items.last,
                        );
                        final isSavings = spot.barIndex == 1;
                        final prefix = isSavings ? 'Quỹ' : 'Tất toán';
                        return LineTooltipItem(
                          '${AppFormatters.formatShortMonthYear(item.date)} · $prefix: ${AppFormatters.formatVndCompact(spot.y)}',
                          AppTypography.mono(
                            context,
                            fontSize: 11,
                            color: isSavings
                                ? palette.accent
                                : palette.textPrimary,
                          ),
                        );
                      }).toList();
                    },
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: debtSpots,
                    isCurved: false,
                    color: palette.textSecondary,
                    barWidth: 2,
                    dotData: const FlDotData(show: false),
                  ),
                  LineChartBarData(
                    spots: savingsSpots,
                    isCurved: false,
                    color: palette.accent,
                    barWidth: 2.5,
                    dotData: FlDotData(
                      show: true,
                      checkToShowDot: (spot, _) =>
                          payoffItem != null &&
                          spot.x.round() == payoffItem.monthIndex,
                      getDotPainter: (spot, percent, bar, index) =>
                          FlDotCirclePainter(
                        radius: 4.5,
                        color: palette.accent,
                        strokeWidth: 2,
                        strokeColor: palette.card,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: palette.textSecondary),
        ),
      ],
    );
  }
}
