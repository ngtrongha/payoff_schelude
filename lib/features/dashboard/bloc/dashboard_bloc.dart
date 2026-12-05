import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/engine/payoff_calculator.dart';
import '../../../core/models/models.dart';
import '../../../core/repositories/payoff_repository.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

/// Reactive BLoC driving Dashboard metrics and recalculating [PayoffProjection]
/// instantaneously whenever savings, transactions, or rates change.
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc({
    required PayoffRepository repository,
    this._calculator = const PayoffCalculator(),
    DateTime Function()? nowProvider,
  }) : _repository = repository,
       _nowProvider = nowProvider ?? DateTime.now,
       super(
         DashboardState(
           isCloudSynced: repository.isCloudSynced,
           syncStatusLabel: repository.syncStatusLabel,
         ),
       ) {
    on<DashboardEvent>(_onEvent);
    _subscription = _repository.watchBundle().listen(
      (bundle) => add(DashboardEvent.bundleUpdated(bundle)),
    );
  }

  final PayoffRepository _repository;
  final PayoffCalculator _calculator;
  final DateTime Function() _nowProvider;
  StreamSubscription<PayoffDataBundle>? _subscription;

  Future<void> _onEvent(
    DashboardEvent event,
    Emitter<DashboardState> emit,
  ) async {
    await event.when(
      started: () => _loadAndCompute(emit, showLoading: state.bundle == null),
      refreshed: () => _loadAndCompute(emit, showLoading: false),
      bundleUpdated: (bundle) async {
        final projection = _calculator.calculateFromBundle(
          bundle,
          asOfDate: _nowProvider(),
        );
        emit(
          state.copyWith(
            isLoading: false,
            bundle: bundle,
            projection: projection,
            errorMessage: null,
            isCloudSynced: _repository.isCloudSynced,
            syncStatusLabel: _repository.syncStatusLabel,
          ),
        );
      },
    );
  }

  Future<void> _loadAndCompute(
    Emitter<DashboardState> emit, {
    required bool showLoading,
  }) async {
    if (showLoading) {
      emit(state.copyWith(isLoading: true, errorMessage: null));
    }
    try {
      final bundle = await _repository.loadBundle();
      final projection = _calculator.calculateFromBundle(
        bundle,
        asOfDate: _nowProvider(),
      );
      emit(
        state.copyWith(
          isLoading: false,
          bundle: bundle,
          projection: projection,
          errorMessage: null,
          isCloudSynced: _repository.isCloudSynced,
          syncStatusLabel: _repository.syncStatusLabel,
        ),
      );
    } catch (error) {
      emit(state.copyWith(isLoading: false, errorMessage: error.toString()));
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
