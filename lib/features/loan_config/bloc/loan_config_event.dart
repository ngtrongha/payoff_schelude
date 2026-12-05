import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/models.dart';

part 'loan_config_event.freezed.dart';

@freezed
sealed class LoanConfigEvent with _$LoanConfigEvent {
  const factory LoanConfigEvent.updateLoanConfig(LoanConfig config) =
      _UpdateLoanConfig;
  const factory LoanConfigEvent.saveInterestRate(InterestRateSchedule rate) =
      _SaveInterestRate;
  const factory LoanConfigEvent.deleteInterestRate(String id) =
      _DeleteInterestRate;
  const factory LoanConfigEvent.saveCardInstallment(CardInstallment card) =
      _SaveCardInstallment;
  const factory LoanConfigEvent.deleteCardInstallment(String id) =
      _DeleteCardInstallment;
  const factory LoanConfigEvent.closeMonthlySnapshot(
    MonthlyScheduleItem item,
    String userId,
  ) = _CloseMonthlySnapshot;
  const factory LoanConfigEvent.applySimulatorGoal({
    required PayoffDataBundle bundle,
    required SimulatorParams params,
    required DateTime date,
  }) = _ApplySimulatorGoal;
  const factory LoanConfigEvent.clearFeedback() = _ClearFeedback;
}
