import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../../core/models/models.dart';
import '../../../core/repositories/payoff_repository.dart';
import 'loan_setup_state.dart';

/// 3-step initial loan setup wizard cubit for newly authenticated users.
class LoanSetupCubit extends Cubit<LoanSetupState> {
  LoanSetupCubit({
    required this._repository,
    required this._userId,
    DateTime? now,
  }) : super(_initialState(now ?? DateTime.now()));

  static const Uuid _uuid = Uuid();
  final PayoffRepository _repository;
  final String _userId;

  static LoanSetupState _initialState(DateTime now) {
    final monthStart = DateTime(now.year, now.month, 1);
    return LoanSetupState(
      startDate: monthStart,
      cardStartDate: monthStart,
      interestRates: const [
        RateMilestoneDraft(effectiveMonth: 1, annualRate: 0.0),
      ],
    );
  }

  void updateVehicleName(String value) =>
      emit(state.copyWith(vehicleName: value, errorMessage: null));

  void updatePrincipal(double value) => emit(
    state.copyWith(principal: value < 0 ? 0.0 : value, errorMessage: null),
  );

  void updateTermMonths(int value) =>
      emit(state.copyWith(termMonths: value < 0 ? 0 : value, errorMessage: null));

  void updateStartDate(DateTime date) => emit(
    state.copyWith(
      startDate: DateTime(date.year, date.month, date.day),
      errorMessage: null,
    ),
  );

  void updateInitialSavings(double value) => emit(
    state.copyWith(
      initialSavings: value < 0 ? 0.0 : value,
      errorMessage: null,
    ),
  );

  void updateExpectedMonthlyNetIncome(double value) => emit(
    state.copyWith(
      expectedMonthlyNetIncome: value < 0 ? 0.0 : value,
      errorMessage: null,
    ),
  );

  void updateSavingsInterestRate(double value) => emit(
    state.copyWith(
      savingsInterestRate: value < 0 ? 0.0 : value,
      errorMessage: null,
    ),
  );

  void updateFeeYear1(double value) => emit(
    state.copyWith(feeYear1: value < 0 ? 0.0 : value, errorMessage: null),
  );

  void updateFeeYear2(double value) => emit(
    state.copyWith(feeYear2: value < 0 ? 0.0 : value, errorMessage: null),
  );

  void updateFeeYear3(double value) => emit(
    state.copyWith(feeYear3: value < 0 ? 0.0 : value, errorMessage: null),
  );

  void updateFeeYear4Plus(double value) => emit(
    state.copyWith(feeYear4Plus: value < 0 ? 0.0 : value, errorMessage: null),
  );

  void addRateMilestone() {
    final lastMonth = state.interestRates.isEmpty
        ? 0
        : state.interestRates
              .map((e) => e.effectiveMonth)
              .reduce((a, b) => a > b ? a : b);
    final nextMonth = (lastMonth + 12).clamp(1, 240);
    emit(
      state.copyWith(
        interestRates: [
          ...state.interestRates,
          RateMilestoneDraft(effectiveMonth: nextMonth, annualRate: 0.0),
        ],
        errorMessage: null,
      ),
    );
  }

  void updateRateMilestone(int index, RateMilestoneDraft draft) {
    if (index < 0 || index >= state.interestRates.length) return;
    final next = [...state.interestRates];
    next[index] = draft;
    emit(state.copyWith(interestRates: next, errorMessage: null));
  }

  void removeRateMilestone(int index) {
    if (state.interestRates.length <= 1) return;
    final next = [...state.interestRates]..removeAt(index);
    emit(state.copyWith(interestRates: next, errorMessage: null));
  }

  void updateTaxRate(double value) => emit(
    state.copyWith(taxRate: value < 0 ? 0.0 : value, errorMessage: null),
  );

  void updateMonthlyMaintenance(double value) => emit(
    state.copyWith(
      monthlyMaintenance: value < 0 ? 0.0 : value,
      errorMessage: null,
    ),
  );

  void updateMaintenanceFrequency(CostFrequency frequency) => emit(
    state.copyWith(maintenanceFrequency: frequency, errorMessage: null),
  );

  void updateBodyInsuranceMonthly(double value) => emit(
    state.copyWith(
      bodyInsuranceMonthly: value < 0 ? 0.0 : value,
      errorMessage: null,
    ),
  );

  void updateBodyInsuranceFrequency(CostFrequency frequency) => emit(
    state.copyWith(bodyInsuranceFrequency: frequency, errorMessage: null),
  );

  void addRecurringCost(RecurringCostItem item) => emit(
    state.copyWith(
      recurringCosts: [...state.recurringCosts, item],
      errorMessage: null,
    ),
  );

  void removeRecurringCost(String id) => emit(
    state.copyWith(
      recurringCosts: state.recurringCosts.where((e) => e.id != id).toList(),
      errorMessage: null,
    ),
  );

  void updateBodyInsuranceStartMonth(int value) => emit(
    state.copyWith(
      bodyInsuranceStartMonth: value < 1 ? 1 : value,
      errorMessage: null,
    ),
  );

  void toggleCardInstallment(bool enabled) =>
      emit(state.copyWith(hasCardInstallment: enabled, errorMessage: null));

  void updateCardName(String value) =>
      emit(state.copyWith(cardName: value, errorMessage: null));

  void updateCardTotalAmount(double value) => emit(
    state.copyWith(
      cardTotalAmount: value < 0 ? 0.0 : value,
      errorMessage: null,
    ),
  );

  void updateCardTermMonths(int value) => emit(
    state.copyWith(
      cardTermMonths: value < 0 ? 0 : value,
      errorMessage: null,
    ),
  );

  void updateCardConversionFee(double value) => emit(
    state.copyWith(
      cardConversionFee: value < 0 ? 0.0 : value,
      errorMessage: null,
    ),
  );

  void updateCardStartDate(DateTime date) => emit(
    state.copyWith(
      cardStartDate: DateTime(date.year, date.month, date.day),
      errorMessage: null,
    ),
  );

  String? validateStep0() {
    if (state.vehicleName.trim().isEmpty) {
      return 'Vui lòng nhập tên xe hoặc tên khoản vay.';
    }
    if (state.principal <= 0) {
      return 'Khoản nợ gốc phải lớn hơn 0.';
    }
    if (state.termMonths < 1 || state.termMonths > 240) {
      return 'Thời gian vay phải từ 1 đến 240 tháng.';
    }
    return null;
  }

  String? validateStep1() {
    if (state.interestRates.isEmpty) {
      return 'Cần ít nhất 1 mốc lãi suất.';
    }
    final months = <int>{};
    for (final rate in state.interestRates) {
      if (rate.effectiveMonth < 1) {
        return 'Tháng áp dụng lãi suất phải >= 1.';
      }
      if (!months.add(rate.effectiveMonth)) {
        return 'Tháng áp dụng ${rate.effectiveMonth} bị trùng lặp.';
      }
      if (rate.annualRate < 0 || rate.annualRate > 100) {
        return 'Lãi suất năm phải từ 0% đến 100%.';
      }
    }
    if (!months.contains(1)) {
      return 'Phải có mốc lãi suất bắt đầu từ tháng 1.';
    }
    return null;
  }

  String? validateStep2() {
    if (state.taxRate < 0 || state.taxRate > 100) {
      return 'Thuế doanh thu phải từ 0% đến 100%.';
    }
    if (state.hasCardInstallment) {
      if (state.cardName.trim().isEmpty) {
        return 'Vui lòng nhập tên thẻ trả góp.';
      }
      if (state.cardTotalAmount <= 0) {
        return 'Số tiền trả góp thẻ phải lớn hơn 0.';
      }
      if (state.cardTermMonths < 1 || state.cardTermMonths > 120) {
        return 'Số tháng góp thẻ phải từ 1 đến 120.';
      }
    }
    return null;
  }

  void nextStep() {
    final err = switch (state.currentStep) {
      0 => validateStep0(),
      1 => validateStep1(),
      _ => null,
    };
    if (err != null) {
      emit(state.copyWith(errorMessage: err));
      return;
    }
    if (state.currentStep < 2) {
      emit(
        state.copyWith(currentStep: state.currentStep + 1, errorMessage: null),
      );
    }
  }

  void previousStep() {
    if (state.currentStep > 0) {
      emit(
        state.copyWith(currentStep: state.currentStep - 1, errorMessage: null),
      );
    }
  }

  Future<bool> submit() async {
    final err = validateStep0() ?? validateStep1() ?? validateStep2();
    if (err != null) {
      emit(state.copyWith(errorMessage: err));
      return false;
    }

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    try {
      final loanId = _uuid.v4();
      final term = state.termMonths;
      final rules = <PrepaymentFeeRule>[
        PrepaymentFeeRule(fromMonth: 1, toMonth: 12, feePercent: state.feeYear1),
        if (term > 12)
          PrepaymentFeeRule(
            fromMonth: 13,
            toMonth: 24,
            feePercent: state.feeYear2,
          ),
        if (term > 24)
          PrepaymentFeeRule(
            fromMonth: 25,
            toMonth: 36,
            feePercent: state.feeYear3,
          ),
        if (term > 36)
          PrepaymentFeeRule(
            fromMonth: 37,
            toMonth: term,
            feePercent: state.feeYear4Plus,
          ),
      ];

      final normalizedMaintenance =
          state.maintenanceFrequency == CostFrequency.yearly
              ? state.monthlyMaintenance / 12.0
              : state.monthlyMaintenance;
      final normalizedBodyInsurance =
          state.bodyInsuranceFrequency == CostFrequency.yearly
              ? state.bodyInsuranceMonthly / 12.0
              : state.bodyInsuranceMonthly;

      final loanConfig = LoanConfig(
        id: loanId,
        userId: _userId,
        vehicleName: state.vehicleName.trim(),
        principal: state.principal,
        termMonths: term,
        prepaymentFeeRules: rules,
        startDate: state.startDate,
        monthlyMaintenance: normalizedMaintenance,
        bodyInsuranceMonthly: normalizedBodyInsurance,
        bodyInsuranceStartMonth: state.bodyInsuranceStartMonth,
        taxRate: state.taxRate,
        savingsInterestRate: state.savingsInterestRate,
        initialSavings: state.initialSavings,
        expectedMonthlyNetIncome: state.expectedMonthlyNetIncome,
        recurringCosts: state.recurringCosts,
      );

      final sortedDrafts = [...state.interestRates]
        ..sort((a, b) => a.effectiveMonth.compareTo(b.effectiveMonth));
      final schedules = sortedDrafts
          .map(
            (draft) => InterestRateSchedule(
              id: _uuid.v4(),
              loanConfigId: loanId,
              userId: _userId,
              effectiveMonth: draft.effectiveMonth,
              annualRate: draft.annualRate,
              note: draft.note.trim(),
            ),
          )
          .toList();

      final cards = <CardInstallment>[
        if (state.hasCardInstallment)
          CardInstallment(
            id: _uuid.v4(),
            userId: _userId,
            cardName: state.cardName.trim(),
            totalAmount: state.cardTotalAmount,
            termMonths: state.cardTermMonths,
            conversionFee: state.cardConversionFee,
            startDate: state.cardStartDate,
          ),
      ];

      await _repository.createInitialSetup(
        loanConfig: loanConfig,
        interestRates: schedules,
        cardInstallments: cards,
      );
      emit(state.copyWith(isSubmitting: false, completed: true));
      return true;
    } catch (error) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: 'Không thể tạo cơ số nợ: $error',
        ),
      );
      return false;
    }
  }
}
