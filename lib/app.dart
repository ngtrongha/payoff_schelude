import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/repositories/payoff_repository.dart';
import 'core/services/app_update_service.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'core/widgets/app_bottom_nav.dart';
import 'core/widgets/app_update_dialog.dart';
import 'features/auth/bloc/auth_bloc.dart';
import 'features/auth/bloc/auth_event.dart';
import 'features/auth/bloc/auth_state.dart';
import 'features/auth/data/auth_gateway.dart';
import 'features/auth/presentation/auth_page.dart';
import 'features/dashboard/bloc/dashboard_bloc.dart';
import 'features/dashboard/bloc/dashboard_event.dart';
import 'features/dashboard/bloc/dashboard_state.dart';
import 'features/dashboard/presentation/dashboard_page.dart';
import 'features/loan_config/bloc/loan_config_bloc.dart';
import 'features/loan_config/bloc/loan_setup_cubit.dart';
import 'features/loan_config/presentation/loan_setup_page.dart';
import 'features/loan_config/presentation/schedule_and_settings_page.dart';
import 'features/simulator/bloc/simulator_cubit.dart';
import 'features/simulator/presentation/simulator_page.dart';
import 'features/transactions/presentation/quick_log_bottom_sheet.dart';

class CarPayoffApp extends StatelessWidget {
  const CarPayoffApp({
    super.key,
    required this.authGateway,
    required this.repository,
    this.prefs,
    this.updateService,
  });

  final AuthGateway authGateway;
  final PayoffRepository repository;
  final SharedPreferences? prefs;
  final AppUpdateService? updateService;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<AppUpdateService?>.value(
      value: updateService,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ThemeCubit(prefs)),
          BlocProvider(
            create: (_) => AuthBloc(
              authGateway: authGateway,
              repository: repository,
            )..add(const AuthEvent.started()),
          ),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return MaterialApp(
              title: 'Sạch Nợ Xe',
              debugShowCheckedModeBanner: false,
              themeMode: themeMode,
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              home: _AuthGate(
                repository: repository,
                updateService: updateService,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _AuthGate extends StatelessWidget {
  const _AuthGate({required this.repository, this.updateService});

  final PayoffRepository repository;
  final AppUpdateService? updateService;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        switch (authState.status) {
          case AuthStatus.checking:
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          case AuthStatus.unauthenticated:
            return const AuthPage();
          case AuthStatus.authenticated:
            final userId = authState.user!.id;
            return MultiBlocProvider(
              key: ValueKey(userId),
              providers: [
                BlocProvider(
                  create: (_) =>
                      DashboardBloc(repository: repository)
                        ..add(const DashboardEvent.started()),
                ),
                BlocProvider(create: (_) => SimulatorCubit()),
                BlocProvider(
                  create: (_) => LoanConfigBloc(repository: repository),
                ),
              ],
              child: _AuthenticatedShell(
                repository: repository,
                userId: userId,
                updateService: updateService,
              ),
            );
        }
      },
    );
  }
}

class _AuthenticatedShell extends StatefulWidget {
  const _AuthenticatedShell({
    required this.repository,
    required this.userId,
    this.updateService,
  });

  final PayoffRepository repository;
  final String userId;
  final AppUpdateService? updateService;

  @override
  State<_AuthenticatedShell> createState() => _AuthenticatedShellState();
}

class _AuthenticatedShellState extends State<_AuthenticatedShell> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    final service = widget.updateService;
    if (service != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _checkForUpdateSilently(service);
      });
    }
  }

  Future<void> _checkForUpdateSilently(AppUpdateService service) async {
    try {
      final info = await service.checkForUpdate();
      if (!mounted ||
          info == null ||
          !info.hasUpdate ||
          service.isTagSkipped(info.tagName)) {
        return;
      }
      await AppUpdateDialog.show(
        context,
        info: info,
        updateService: service,
        allowSkipVersion: true,
      );
    } catch (_) {
      // Ignore silent startup check failures (offline / rate limit).
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return BlocConsumer<DashboardBloc, DashboardState>(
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
      builder: (context, state) {
        if (state.isLoading && state.bundle == null && !state.needsLoanSetup) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state.errorMessage != null &&
            state.bundle == null &&
            !state.needsLoanSetup) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.errorMessage!,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: palette.negative),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () => context.read<DashboardBloc>().add(
                        const DashboardEvent.started(),
                      ),
                      child: const Text('Thử lại'),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => context.read<AuthBloc>().add(
                        const AuthEvent.signOutRequested(),
                      ),
                      child: const Text('Đăng xuất'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        if (state.needsLoanSetup) {
          return BlocProvider(
            create: (_) => LoanSetupCubit(
              repository: widget.repository,
              userId: widget.userId,
            ),
            child: const LoanSetupPage(),
          );
        }

        return Scaffold(
          body: IndexedStack(
            index: _selectedIndex,
            children: [
              DashboardPage(repository: widget.repository),
              const SimulatorPage(),
              const ScheduleAndSettingsPage(),
            ],
          ),
          bottomNavigationBar: AppBottomNav(
            selectedIndex: _selectedIndex,
            onTabSelected: (index) => setState(() => _selectedIndex = index),
            onQuickLogPressed: () {
              final dashState = context.read<DashboardBloc>().state;
              if (dashState.bundle == null || dashState.projection == null) {
                return;
              }
              QuickLogBottomSheet.show(
                context,
                repository: widget.repository,
                bundle: dashState.bundle!,
                projection: dashState.projection!,
                initialTabIndex: 0,
              );
            },
          ),
        );
      },
    );
  }
}
