import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/repositories/repository_manager.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'core/widgets/app_bottom_nav.dart';
import 'features/dashboard/bloc/dashboard_bloc.dart';
import 'features/dashboard/bloc/dashboard_event.dart';
import 'features/dashboard/bloc/dashboard_state.dart';
import 'features/dashboard/presentation/dashboard_page.dart';
import 'features/loan_config/bloc/loan_config_bloc.dart';
import 'features/loan_config/presentation/schedule_and_settings_page.dart';
import 'features/simulator/bloc/simulator_cubit.dart';
import 'features/simulator/presentation/simulator_page.dart';
import 'features/transactions/presentation/quick_log_bottom_sheet.dart';

class CarPayoffApp extends StatefulWidget {
  const CarPayoffApp({
    super.key,
    required this.repositoryManager,
    this.prefs,
  });

  final RepositoryManager repositoryManager;
  final SharedPreferences? prefs;

  @override
  State<CarPayoffApp> createState() => _CarPayoffAppState();
}

class _CarPayoffAppState extends State<CarPayoffApp> {
  @override
  void initState() {
    super.initState();
    widget.repositoryManager.addListener(_onRepoChanged);
  }

  @override
  void dispose() {
    widget.repositoryManager.removeListener(_onRepoChanged);
    super.dispose();
  }

  void _onRepoChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final activeRepo = widget.repositoryManager.repository;

    return BlocProvider(
      create: (_) => ThemeCubit(widget.prefs),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MultiBlocProvider(
            key: ValueKey(activeRepo.isCloudSynced),
            providers: [
              BlocProvider(
                create: (_) =>
                    DashboardBloc(repository: activeRepo)
                      ..add(const DashboardEvent.started()),
              ),
              BlocProvider(create: (_) => SimulatorCubit()),
              BlocProvider(
                create: (_) => LoanConfigBloc(repository: activeRepo),
              ),
            ],
            child: MaterialApp(
              title: 'Car Payoff Tracker',
              debugShowCheckedModeBanner: false,
              themeMode: themeMode,
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              home: _AppShell(repositoryManager: widget.repositoryManager),
            ),
          );
        },
      ),
    );
  }
}

class _AppShell extends StatefulWidget {
  const _AppShell({required this.repositoryManager});

  final RepositoryManager repositoryManager;

  @override
  State<_AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<_AppShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final repo = widget.repositoryManager.repository;

    return BlocListener<DashboardBloc, DashboardState>(
      listenWhen: (prev, curr) =>
          prev.projection != curr.projection || prev.bundle != curr.bundle,
      listener: (context, state) {
        if (state.bundle != null && state.projection != null) {
          context.read<SimulatorCubit>().syncFromLive(
            state.bundle!,
            state.projection!,
          );
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: _selectedIndex,
          children: [
            DashboardPage(repository: repo),
            const SimulatorPage(),
            ScheduleAndSettingsPage(
              repositoryManager: widget.repositoryManager,
            ),
          ],
        ),
        bottomNavigationBar: AppBottomNav(
          selectedIndex: _selectedIndex,
          onTabSelected: (index) => setState(() => _selectedIndex = index),
          onQuickLogPressed: () {
            final state = context.read<DashboardBloc>().state;
            if (state.bundle == null || state.projection == null) return;
            QuickLogBottomSheet.show(
              context,
              repository: repo,
              bundle: state.bundle!,
              projection: state.projection!,
              initialTabIndex: 0,
            );
          },
        ),
      ),
    );
  }
}
