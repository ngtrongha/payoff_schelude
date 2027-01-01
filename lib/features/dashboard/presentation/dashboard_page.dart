import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/repositories/payoff_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../loan_config/bloc/loan_config_bloc.dart';
import '../../loan_config/bloc/loan_config_event.dart';
import '../../savings/bloc/savings_state.dart';
import '../../transactions/presentation/quick_log_bottom_sheet.dart';
import '../bloc/dashboard_bloc.dart';
import '../bloc/dashboard_event.dart';
import '../bloc/dashboard_state.dart';
import 'widgets/battery_advisor_card.dart';
import 'widgets/convergence_chart_card.dart';
import 'widgets/hero_payoff_card.dart';
import 'widgets/monthly_cashflow_card.dart';
import 'widgets/recent_activity_card.dart';
import 'widgets/savings_fund_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({
    super.key,
    required this.repository,
    this.nowProvider,
  });

  final PayoffRepository repository;
  final DateTime Function()? nowProvider;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final now = (nowProvider ?? DateTime.now)();
    final monthPill =
        'Tháng ${now.month.toString().padLeft(2, '0')}/${now.year}';

    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        final bundle = state.bundle;
        final projection = state.projection;
        final isDark = context.watch<ThemeCubit>().state == ThemeMode.dark;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: palette.background,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            titleSpacing: 16,
            title: Row(
              children: [
                Icon(LucideIcons.car, size: 18, color: palette.accent),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    bundle?.loanConfig.vehicleName ?? 'Sạch Nợ Xe',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            actions: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: palette.raised,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: palette.hairline),
                ),
                child: Text(
                  monthPill,
                  style: AppTypography.mono(
                    context,
                    fontSize: 12,
                    color: palette.textSecondary,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => context.read<ThemeCubit>().toggleTheme(),
                icon: Icon(
                  isDark ? LucideIcons.sun : LucideIcons.moon,
                  size: 18,
                  color: palette.textSecondary,
                ),
                tooltip: isDark ? 'Chuyển giao diện sáng' : 'Chuyển giao diện tối',
              ),
            ],
          ),
          body: state.isLoading && projection == null
              ? const Center(child: CircularProgressIndicator())
              : state.errorMessage != null && projection == null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.errorMessage!,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () => context.read<DashboardBloc>().add(
                            const DashboardEvent.started(),
                          ),
                          child: const Text('Thử lại'),
                        ),
                      ],
                    ),
                  ),
                )
              : projection == null || bundle == null
              ? const SizedBox.shrink()
              : RefreshIndicator(
                  color: palette.accent,
                  onRefresh: () async {
                    context.read<DashboardBloc>().add(
                      const DashboardEvent.refreshed(),
                    );
                  },
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    children: [
                      HeroPayoffCard(
                        projection: projection,
                        termMonths: bundle.loanConfig.termMonths,
                      ),
                      const SizedBox(height: 12),
                      SavingsFundCard(
                        projection: projection,
                        onDeposit: () => QuickLogBottomSheet.show(
                          context,
                          repository: repository,
                          bundle: bundle,
                          projection: projection,
                          initialTabIndex: 1,
                          initialSavingsMode: SavingsOperationMode.deposit,
                        ),
                        onWithdraw: () => QuickLogBottomSheet.show(
                          context,
                          repository: repository,
                          bundle: bundle,
                          projection: projection,
                          initialTabIndex: 1,
                          initialSavingsMode: SavingsOperationMode.withdraw,
                        ),
                        onReconcile: () => QuickLogBottomSheet.show(
                          context,
                          repository: repository,
                          bundle: bundle,
                          projection: projection,
                          initialTabIndex: 1,
                          initialSavingsMode: SavingsOperationMode.reconcile,
                        ),
                      ),
                      const SizedBox(height: 12),
                      MonthlyCashflowCard(
                        projection: projection,
                        referenceDate: now,
                        hasActiveCard: bundle.cardInstallments.isNotEmpty,
                      ),
                      const SizedBox(height: 12),
                      BatteryAdvisorCard(
                        chargingLogs: bundle.chargingLogs,
                        referenceDate: now,
                        freeChargingPrograms:
                            bundle.loanConfig.freeChargingPrograms,
                        onProgramsChanged: (programs) =>
                            context.read<LoanConfigBloc>().add(
                              LoanConfigEvent.updateLoanConfig(
                                bundle.loanConfig.copyWith(
                                  freeChargingPrograms: programs,
                                ),
                              ),
                            ),
                        onLogCharge: () => QuickLogBottomSheet.show(
                          context,
                          repository: repository,
                          bundle: bundle,
                          projection: projection,
                          initialTabIndex: 2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ConvergenceChartCard(projection: projection),
                      const SizedBox(height: 12),
                      RecentActivityCard(bundle: bundle),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
