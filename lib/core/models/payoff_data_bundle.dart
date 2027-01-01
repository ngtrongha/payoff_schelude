import 'package:freezed_annotation/freezed_annotation.dart';

import 'card_installment.dart';
import 'charging_log.dart';
import 'interest_rate_schedule.dart';
import 'loan_config.dart';
import 'monthly_snapshot.dart';
import 'savings_log.dart';
import 'transaction_record.dart';

part 'payoff_data_bundle.freezed.dart';

/// Complete data snapshot loaded from repository and fed into [PayoffCalculator].
@freezed
abstract class PayoffDataBundle with _$PayoffDataBundle {
  const factory PayoffDataBundle({
    required LoanConfig loanConfig,
    @Default([]) List<InterestRateSchedule> interestRates,
    @Default([]) List<CardInstallment> cardInstallments,
    @Default([]) List<TransactionRecord> transactions,
    @Default([]) List<SavingsLog> savingsLogs,
    @Default([]) List<MonthlySnapshot> monthlySnapshots,
    @Default([]) List<ChargingLog> chargingLogs,
  }) = _PayoffDataBundle;
}
