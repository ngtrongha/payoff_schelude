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
    required this._repository,
    this._calculator = const PayoffCalculator(),
    DateTime Function()? nowProvider,
  }) : _nowProvider = nowProvider ?? DateTime.now,
       super(const DashboardState()) {
    on<DashboardEvent>(_onEvent);
    _subscription = _repository.watchBundle().listen(
      (bundle) => add(DashboardEvent.bundleUpdated(bundle)),
    );
  }

  final PayoffRepository _repository;
  final PayoffCalculator _calculator;
  final DateTime Function() _nowProvider;
  StreamSubscription<PayoffDataBundle?>? _subscription;

  Future<void> _onEvent(
    DashboardEvent event,
    Emitter<DashboardState> emit,
  ) async {
    await event.when(
      started: () => _loadAndCompute(emit, showLoading: state.bundle == null),
      refreshed: () => _loadAndCompute(emit, showLoading: false),
      bundleUpdated: (bundle) async {
        if (bundle == null) {
          emit(
            state.copyWith(
              isLoading: false,
              needsLoanSetup: true,
              bundle: null,
              projection: null,
              errorMessage: null,
            ),
          );
          return;
        }
        final projection = _calculator.calculateFromBundle(
          bundle,
          asOfDate: _nowProvider(),
        );
        emit(
          state.copyWith(
            isLoading: false,
            needsLoanSetup: false,
            bundle: bundle,
            projection: projection,
            errorMessage: null,
          ),
        );
      },
      deleteTransaction: (id) async {
        try {
          await _repository.deleteTransaction(id);
        } catch (error) {
          emit(state.copyWith(errorMessage: error.toString()));
        }
      },
      deleteSavingsLog: (id) async {
        try {
          await _repository.deleteSavingsLog(id);
        } catch (error) {
          emit(state.copyWith(errorMessage: error.toString()));
        }
      },
      deleteChargingLog: (id, linkedTransactionId) async {
        try {
          await _repository.deleteChargingLog(
            id,
            linkedTransactionId: linkedTransactionId,
          );
        } catch (error) {
          emit(state.copyWith(errorMessage: error.toString()));
        }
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
      if (bundle == null) {
        emit(
          state.copyWith(
            isLoading: false,
            needsLoanSetup: true,
            bundle: null,
            projection: null,
            errorMessage: null,
          ),
        );
        return;
      }
      final projection = _calculator.calculateFromBundle(
        bundle,
        asOfDate: _nowProvider(),
      );
      emit(
        state.copyWith(
          isLoading: false,
          needsLoanSetup: false,
          bundle: bundle,
          projection: projection,
          errorMessage: null,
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
