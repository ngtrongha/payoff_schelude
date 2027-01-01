import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/engine/battery_charge_advisor.dart';
import '../../../core/engine/free_charging_evaluator.dart';
import '../../../core/models/models.dart';
import '../../../core/repositories/payoff_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../charging/bloc/charging_log_cubit.dart';
import '../../charging/presentation/charging_quick_tab.dart';
import '../../savings/bloc/savings_cubit.dart';
import '../../savings/bloc/savings_state.dart';
import '../../savings/presentation/savings_quick_tab.dart';
import '../bloc/quick_log_cubit.dart';
import 'transaction_quick_tab.dart';

/// Sub-5-second modal bottom sheet hosting [TransactionQuickTab] and [SavingsQuickTab].
class QuickLogBottomSheet extends StatefulWidget {
  const QuickLogBottomSheet({
    super.key,
    required this.repository,
    required this.bundle,
    required this.projection,
    this.initialTabIndex = 0,
    this.initialSavingsMode = SavingsOperationMode.deposit,
  });

  final PayoffRepository repository;
  final PayoffDataBundle bundle;
  final PayoffProjection projection;
  final int initialTabIndex;
  final SavingsOperationMode initialSavingsMode;

  static Future<bool?> show(
    BuildContext context, {
    required PayoffRepository repository,
    required PayoffDataBundle bundle,
    required PayoffProjection projection,
    int initialTabIndex = 0,
    SavingsOperationMode initialSavingsMode = SavingsOperationMode.deposit,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => QuickLogBottomSheet(
        repository: repository,
        bundle: bundle,
        projection: projection,
        initialTabIndex: initialTabIndex,
        initialSavingsMode: initialSavingsMode,
      ),
    );
  }

  @override
  State<QuickLogBottomSheet> createState() => _QuickLogBottomSheetState();
}

class _QuickLogBottomSheetState extends State<QuickLogBottomSheet> {
  late int _tabIndex;

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTabIndex;
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final advice = const BatteryChargeAdvisor().recommend(
      widget.bundle.chargingLogs,
    );
    final freeChargingOverview = const FreeChargingEvaluator().evaluate(
      widget.bundle.loanConfig.freeChargingPrograms,
      chargingLogs: widget.bundle.chargingLogs,
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => QuickLogCubit(
            repository: widget.repository,
            userId: widget.bundle.loanConfig.userId,
            taxRatePercent: widget.bundle.loanConfig.taxRate,
          ),
        ),
        BlocProvider(
          create: (_) => SavingsCubit(
            repository: widget.repository,
            bundle: widget.bundle,
            currentProjection: widget.projection,
            initialMode: widget.initialSavingsMode,
          ),
        ),
        BlocProvider(
          create: (_) => ChargingLogCubit(
            repository: widget.repository,
            userId: widget.bundle.loanConfig.userId,
            initialEndPercent: advice.recommendedTargetPercent,
            initialChargeType: advice.preferredChargeType ?? ChargeType.dc,
          ),
        ),
      ],
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: palette.textMuted.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: palette.raised,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: palette.hairline),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _TabPill(
                        label: 'Thu/Chi',
                        selected: _tabIndex == 0,
                        onTap: () => setState(() => _tabIndex = 0),
                      ),
                    ),
                    Expanded(
                      child: _TabPill(
                        label: 'Quỹ',
                        selected: _tabIndex == 1,
                        onTap: () => setState(() => _tabIndex = 1),
                      ),
                    ),
                    Expanded(
                      child: _TabPill(
                        label: 'Sạc pin',
                        selected: _tabIndex == 2,
                        onTap: () => setState(() => _tabIndex = 2),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (_tabIndex == 0)
                const TransactionQuickTab()
              else if (_tabIndex == 1)
                const SavingsQuickTab()
              else
                ChargingQuickTab(
                  advice: advice,
                  freeChargingOverview: freeChargingOverview,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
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
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? palette.card : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: selected ? Border.all(color: palette.hairline) : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
            color: selected ? palette.textPrimary : palette.textMuted,
          ),
        ),
      ),
    );
  }
}
