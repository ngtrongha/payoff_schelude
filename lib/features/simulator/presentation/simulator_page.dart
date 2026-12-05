import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/models/models.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/hairline_card.dart';
import '../../dashboard/bloc/dashboard_bloc.dart';
import '../../loan_config/bloc/loan_config_bloc.dart';
import '../../loan_config/bloc/loan_config_event.dart';
import '../bloc/simulator_cubit.dart';
import '../bloc/simulator_state.dart';

class SimulatorPage extends StatelessWidget {
  const SimulatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return BlocBuilder<SimulatorCubit, SimulatorState>(
      builder: (context, state) {
        final cubit = context.read<SimulatorCubit>();
        final live = state.liveProjection;
        final sim = state.simulatedProjection;
        final bundle = context.watch<DashboardBloc>().state.bundle;

        if (live == null || sim == null || bundle == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final delta = state.monthsDelta;
        final badgeColor = delta > 0
            ? palette.positive
            : (delta < 0 ? palette.negative : palette.textSecondary);
        final badgeBg = delta > 0
            ? palette.positiveSurface
            : (delta < 0 ? palette.negativeSurface : palette.raised);
        final badgeLabel = delta > 0
            ? 'Rút ngắn $delta tháng'
            : (delta < 0
                  ? 'Kéo dài ${delta.abs()} tháng'
                  : 'Không đổi thời gian');

        final savingsRate =
            state.params.savingsInterestRateOverride ??
            bundle.loanConfig.savingsInterestRate;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: palette.background,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            titleSpacing: 16,
            title: Text(
              'Mô phỏng co giãn',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            actions: [
              TextButton.icon(
                onPressed: cubit.reset,
                icon: Icon(
                  LucideIcons.rotateCcw,
                  size: 15,
                  color: palette.textSecondary,
                ),
                label: Text(
                  'Đặt lại',
                  style: TextStyle(color: palette.textSecondary),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: HairlineCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Hiện tại',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(height: 4),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    AppFormatters.formatMonthYear(
                                      live.estimatedPayoffDate,
                                    ),
                                    style: AppTypography.mono(
                                      context,
                                      fontSize: 18,
                                      color: palette.textSecondary,
                                    ),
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
                                Text(
                                  'Giả lập mới',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(height: 4),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    AppFormatters.formatMonthYear(
                                      sim.estimatedPayoffDate,
                                    ),
                                    key: const Key('sim_payoff_date'),
                                    style: AppTypography.mono(
                                      context,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: palette.accent,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: badgeBg,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          badgeLabel,
                          key: const Key('sim_delta_badge'),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: badgeColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Divider(color: palette.hairline),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Tiết kiệm tiền lãi:',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            AppFormatters.formatVnd(
                              state.interestSaved,
                              includeSign: true,
                            ),
                            style: AppTypography.mono(
                              context,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: state.interestSaved >= 0
                                  ? palette.positive
                                  : palette.negative,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Tổng tất toán 1 lần:',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            AppFormatters.formatVnd(sim.finalLumpSumAmount),
                            style: AppTypography.mono(
                              context,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  children: [
                    _SliderCard(
                      sliderKey: const Key('slider_extra_monthly'),
                      title: 'Số tiền để dành thêm mỗi tháng',
                      valueLabel: AppFormatters.formatVnd(
                        state.params.extraMonthlySavings,
                        includeSign: state.params.extraMonthlySavings > 0,
                      ),
                      minLabel: '0 ₫',
                      maxLabel: '+15.000.000 ₫',
                      value: state.params.extraMonthlySavings,
                      min: 0,
                      max: 15000000,
                      divisions: 30,
                      onChanged: cubit.updateExtraMonthly,
                    ),
                    const SizedBox(height: 12),
                    _SliderCard(
                      sliderKey: const Key('slider_one_time_deposit'),
                      title: 'Nạp thêm 1 cục vào Quỹ để dành',
                      valueLabel: AppFormatters.formatVnd(
                        state.params.oneTimeLumpSumDeposit,
                        includeSign: state.params.oneTimeLumpSumDeposit > 0,
                      ),
                      minLabel: '0 ₫',
                      maxLabel: '+150.000.000 ₫',
                      value: state.params.oneTimeLumpSumDeposit,
                      min: 0,
                      max: 150000000,
                      divisions: 30,
                      onChanged: cubit.updateOneTimeDeposit,
                    ),
                    const SizedBox(height: 12),
                    _SliderCard(
                      sliderKey: const Key('slider_floating_rate_delta'),
                      title: 'Giả định lãi suất thả nổi',
                      valueLabel: AppFormatters.formatPercent(
                        state.params.floatingRateDeltaPercent,
                        suffix: '%/năm',
                        includeSign: true,
                      ),
                      minLabel: '-3,0%',
                      maxLabel: '+4,0%',
                      value: state.params.floatingRateDeltaPercent,
                      min: -3.0,
                      max: 4.0,
                      divisions: 70,
                      onChanged: cubit.updateFloatingRateDelta,
                    ),
                    const SizedBox(height: 12),
                    _SliderCard(
                      sliderKey: const Key('slider_savings_rate'),
                      title: 'Lãi suất gửi tiết kiệm của Quỹ',
                      valueLabel: AppFormatters.formatPercent(
                        savingsRate,
                        suffix: '%/năm',
                      ),
                      minLabel: '0,0%',
                      maxLabel: '9,0%',
                      value: savingsRate.clamp(0.0, 9.0),
                      min: 0.0,
                      max: 9.0,
                      divisions: 36,
                      onChanged: cubit.updateSavingsRate,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 44,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                backgroundColor: palette.raised,
                                foregroundColor: palette.textPrimary,
                                side: BorderSide(color: palette.hairline),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              onPressed: cubit.reset,
                              child: const Text('Đặt lại'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: SizedBox(
                            height: 44,
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: palette.accent,
                                foregroundColor: palette.onAccent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              onPressed:
                                  state.params.oneTimeLumpSumDeposit <= 0 &&
                                          (savingsRate -
                                                      bundle
                                                          .loanConfig
                                                          .savingsInterestRate)
                                                  .abs() <
                                              0.01
                                      ? null
                                      : () => _confirmApplyGoal(
                                          context,
                                          bundle,
                                          state.params,
                                        ),
                              child: const Text(
                                'Áp dụng vào Quỹ',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmApplyGoal(
    BuildContext context,
    PayoffDataBundle bundle,
    SimulatorParams params,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Áp dụng giả lập vào thực tế'),
        content: Text(
          params.oneTimeLumpSumDeposit > 0
              ? 'Hệ thống sẽ ghi nhận khoản nạp ${AppFormatters.formatVnd(params.oneTimeLumpSumDeposit)} vào Quỹ để dành và cập nhật lãi suất tiết kiệm Quỹ.'
              : 'Hệ thống sẽ cập nhật lãi suất gửi tiết kiệm của Quỹ theo mức mô phỏng.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Xác nhận'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      context.read<LoanConfigBloc>().add(
        LoanConfigEvent.applySimulatorGoal(
          bundle: bundle,
          params: params,
          date: DateTime.now(),
        ),
      );
      context.read<SimulatorCubit>().reset();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã áp dụng thay đổi vào dữ liệu thực tế')),
      );
    }
  }
}

class _SliderCard extends StatelessWidget {
  const _SliderCard({
    required this.sliderKey,
    required this.title,
    required this.valueLabel,
    required this.minLabel,
    required this.maxLabel,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final Key sliderKey;
  final String title;
  final String valueLabel;
  final String minLabel;
  final String maxLabel;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return HairlineCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: palette.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                valueLabel,
                style: AppTypography.mono(
                  context,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: palette.accent,
                ),
              ),
            ],
          ),
          Slider(
            key: sliderKey,
            value: value.clamp(min, max),
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                minLabel,
                style: AppTypography.mono(
                  context,
                  fontSize: 11,
                  color: palette.textMuted,
                ),
              ),
              Text(
                maxLabel,
                style: AppTypography.mono(
                  context,
                  fontSize: 11,
                  color: palette.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
