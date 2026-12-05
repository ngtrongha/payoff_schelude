import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/repositories/repository_manager.dart';
import '../../../core/theme/app_colors.dart';
import '../../dashboard/bloc/dashboard_bloc.dart';
import '../bloc/loan_config_bloc.dart';
import '../bloc/loan_config_event.dart';
import '../bloc/loan_config_state.dart';
import 'widgets/schedule_tab.dart';
import 'widgets/settings_tab.dart';

class ScheduleAndSettingsPage extends StatefulWidget {
  const ScheduleAndSettingsPage({super.key, required this.repositoryManager});

  final RepositoryManager repositoryManager;

  @override
  State<ScheduleAndSettingsPage> createState() =>
      _ScheduleAndSettingsPageState();
}

class _ScheduleAndSettingsPageState extends State<ScheduleAndSettingsPage> {
  int _segmentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final dashboardState = context.watch<DashboardBloc>().state;
    final bundle = dashboardState.bundle;
    final projection = dashboardState.projection;

    return BlocListener<LoanConfigBloc, LoanConfigState>(
      listener: (context, state) {
        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<LoanConfigBloc>().add(
            const LoanConfigEvent.clearFeedback(),
          );
        } else if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              backgroundColor: palette.negative,
            ),
          );
          context.read<LoanConfigBloc>().add(
            const LoanConfigEvent.clearFeedback(),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: palette.background,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          titleSpacing: 16,
          title: Text(
            bundle?.loanConfig.vehicleName ?? 'VinFast Limo Green',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        body: bundle == null || projection == null
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: palette.raised,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: palette.hairline),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _SegmentButton(
                              label: 'Lịch trả nợ',
                              selected: _segmentIndex == 0,
                              onTap: () => setState(() => _segmentIndex = 0),
                            ),
                          ),
                          Expanded(
                            child: _SegmentButton(
                              label: 'Cấu hình',
                              selected: _segmentIndex == 1,
                              onTap: () => setState(() => _segmentIndex = 1),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: _segmentIndex == 0
                        ? ScheduleTab(
                            projection: projection,
                            userId: bundle.loanConfig.userId,
                          )
                        : SettingsTab(
                            bundle: bundle,
                            repositoryManager: widget.repositoryManager,
                          ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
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
