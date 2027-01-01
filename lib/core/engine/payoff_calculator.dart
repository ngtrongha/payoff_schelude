import 'dart:math' as math;

import '../models/card_installment.dart';
import '../models/interest_rate_schedule.dart';
import '../models/loan_config.dart';
import '../models/monthly_schedule_item.dart';
import '../models/monthly_snapshot.dart';
import '../models/payoff_data_bundle.dart';
import '../models/payoff_projection.dart';
import '../models/prepayment_fee_rule.dart';
import '../models/savings_log.dart';
import '../models/simulator_params.dart';
import '../models/transaction_record.dart';
import '../utils/formatters.dart';

/// Pure Dart Auto Payoff Engine.
///
/// Computes monthly debt amortization, mandatory obligations, actual vs.
/// projected Lump-Sum Payoff Fund progression, and the exact early payoff
/// intersection month where `LumpSumFund >= RemainingDebt * (1 + FeeRate)`.
class PayoffCalculator {
  const PayoffCalculator();

  /// Convenience wrapper accepting a [PayoffDataBundle].
  PayoffProjection calculateFromBundle(
    PayoffDataBundle bundle, {
    SimulatorParams simulator = SimulatorParams.none,
    DateTime? asOfDate,
    int? baselinePayoffMonthOverride,
  }) {
    return calculate(
      loanConfig: bundle.loanConfig,
      interestRates: bundle.interestRates,
      cardInstallments: bundle.cardInstallments,
      transactions: bundle.transactions,
      savingsLogs: bundle.savingsLogs,
      monthlySnapshots: bundle.monthlySnapshots,
      simulator: simulator,
      asOfDate: asOfDate,
      baselinePayoffMonthOverride: baselinePayoffMonthOverride,
    );
  }

  /// Calculates full [PayoffProjection] and monthly schedule.
  PayoffProjection calculate({
    required LoanConfig loanConfig,
    required List<InterestRateSchedule> interestRates,
    List<CardInstallment> cardInstallments = const [],
    List<TransactionRecord> transactions = const [],
    List<SavingsLog> savingsLogs = const [],
    List<MonthlySnapshot> monthlySnapshots = const [],
    SimulatorParams simulator = SimulatorParams.none,
    DateTime? asOfDate,
    int? baselinePayoffMonthOverride,
  }) {
    final effectiveAsOf = asOfDate ?? DateTime.now();

    final int baselinePayoffMonth =
        baselinePayoffMonthOverride ??
        _simulate(
          loanConfig: loanConfig,
          interestRates: interestRates,
          cardInstallments: cardInstallments,
          transactions: const [],
          savingsLogs: const [],
          monthlySnapshots: const [],
          simulator: SimulatorParams.none,
          asOfDate: effectiveAsOf,
        ).estimatedPayoffMonth;

    final result = _simulate(
      loanConfig: loanConfig,
      interestRates: interestRates,
      cardInstallments: cardInstallments,
      transactions: transactions,
      savingsLogs: savingsLogs,
      monthlySnapshots: monthlySnapshots,
      simulator: simulator,
      asOfDate: effectiveAsOf,
    );

    final monthsSavedOrDelayed =
        baselinePayoffMonth - result.estimatedPayoffMonth;
    final monthsSavedVsTerm =
        loanConfig.termMonths - result.estimatedPayoffMonth;

    return PayoffProjection(
      estimatedPayoffMonth: result.estimatedPayoffMonth,
      estimatedPayoffDate: result.estimatedPayoffDate,
      baselinePayoffMonth: baselinePayoffMonth,
      monthsSavedOrDelayed: monthsSavedOrDelayed,
      monthsSavedVsTerm: monthsSavedVsTerm,
      currentMonthIndex: result.currentMonthIndex,
      currentSavingsBalance: result.currentSavingsBalance,
      currentPayoffTarget: result.currentPayoffTarget,
      remainingNeededForPayoff: result.remainingNeededForPayoff,
      progressPercent: result.progressPercent,
      currentMonthCashIn: result.currentMonthCashIn,
      currentMonthObligation: result.currentMonthObligation,
      currentMonthExpectedSurplus: result.currentMonthExpectedSurplus,
      totalInterestPaid: result.totalInterestPaid,
      finalLumpSumAmount: result.finalLumpSumAmount,
      projectedMonthlyNetIncomeUsed: result.projectedMonthlyNetIncomeUsed,
      monthlySchedule: result.monthlySchedule,
    );
  }

  _SimulationResult _simulate({
    required LoanConfig loanConfig,
    required List<InterestRateSchedule> interestRates,
    required List<CardInstallment> cardInstallments,
    required List<TransactionRecord> transactions,
    required List<SavingsLog> savingsLogs,
    required List<MonthlySnapshot> monthlySnapshots,
    required SimulatorParams simulator,
    required DateTime asOfDate,
  }) {
    final termMonths = math.max(1, loanConfig.termMonths);
    final rawCurrentMonth = AppFormatters.monthIndexFromStart(
      loanConfig.startDate,
      asOfDate,
    );
    final currentMonthIndex = rawCurrentMonth.clamp(0, termMonths);

    final sortedRates = [...interestRates]
      ..sort((a, b) => a.effectiveMonth.compareTo(b.effectiveMonth));

    // Group transactions, savings logs, and snapshots by monthKey.
    final txByMonth = <String, List<TransactionRecord>>{};
    for (final tx in transactions) {
      final key = AppFormatters.monthKeyFromDate(tx.date);
      (txByMonth[key] ??= []).add(tx);
    }

    final savingsByMonth = <String, List<SavingsLog>>{};
    double preStartDirectDelta = 0.0;
    for (final log in savingsLogs) {
      final mIdx = AppFormatters.monthIndexFromStart(
        loanConfig.startDate,
        log.date,
      );
      if (mIdx < 1 || (currentMonthIndex == 0 && mIdx == 1)) {
        if (log.type == SavingsLogType.deposit) {
          preStartDirectDelta += log.amount;
        } else if (log.type == SavingsLogType.withdraw) {
          preStartDirectDelta -= log.amount;
        }
        continue;
      }
      final key = AppFormatters.monthKeyFromDate(log.date);
      (savingsByMonth[key] ??= []).add(log);
    }

    final snapshotByMonth = <String, MonthlySnapshot>{
      for (final snap in monthlySnapshots) snap.monthKey: snap,
    };

    double lumpSumFund = loanConfig.initialSavings + preStartDirectDelta;
    if (currentMonthIndex == 0 && simulator.oneTimeLumpSumDeposit != 0) {
      lumpSumFund += simulator.oneTimeLumpSumDeposit;
    }

    double remainingDebt = loanConfig.principal;

    // Immediate payoff check prior to month 1 (e.g. initialSavings already covers payoff).
    final day0FeeRate = _resolvePrepaymentFeeRate(
      loanConfig.prepaymentFeeRules,
      1,
    );
    final day0PayoffTarget = remainingDebt * (1.0 + day0FeeRate / 100.0);
    if (currentMonthIndex == 0 && lumpSumFund >= day0PayoffTarget) {
      return _SimulationResult(
        estimatedPayoffMonth: 0,
        estimatedPayoffDate: DateTime(
          loanConfig.startDate.year,
          loanConfig.startDate.month,
          1,
        ),
        currentMonthIndex: 0,
        currentSavingsBalance: lumpSumFund,
        currentPayoffTarget: day0PayoffTarget,
        remainingNeededForPayoff: 0.0,
        progressPercent: 1.0,
        currentMonthCashIn: 0.0,
        currentMonthObligation: 0.0,
        currentMonthExpectedSurplus: 0.0,
        totalInterestPaid: 0.0,
        finalLumpSumAmount: day0PayoffTarget,
        projectedMonthlyNetIncomeUsed: loanConfig.expectedMonthlyNetIncome,
        monthlySchedule: const [],
      );
    }

    // Determine projected monthly net cash-in from up to 3 most recent actual months.
    final projectedMonthlyNetIncome = _computeProjectedMonthlyNetIncome(
      loanConfig: loanConfig,
      currentMonthIndex: currentMonthIndex,
      txByMonth: txByMonth,
      snapshotByMonth: snapshotByMonth,
    );

    final schedule = <MonthlyScheduleItem>[];
    double totalInterestPaid = 0.0;
    int estimatedPayoffMonth = termMonths;
    DateTime estimatedPayoffDate = AppFormatters.dateForMonthIndex(
      loanConfig.startDate,
      termMonths,
    );
    double finalLumpSumAmount = 0.0;

    double currentSavingsBalance = lumpSumFund;
    double currentPayoffTarget = day0PayoffTarget;
    double currentMonthCashIn = 0.0;
    double currentMonthObligation = 0.0;
    double currentMonthExpectedSurplus = 0.0;
    bool capturedCurrentMonth = currentMonthIndex == 0;

    final basePrincipalPerMonth = loanConfig.principal / termMonths;

    for (var m = 1; m <= termMonths; m++) {
      final monthDate = AppFormatters.dateForMonthIndex(
        loanConfig.startDate,
        m,
      );
      final monthKey = AppFormatters.monthKeyFromDate(monthDate);
      final isActual = m <= currentMonthIndex;

      // 1. Resolve interest rate for month m.
      final baseRate = _resolveAnnualRate(sortedRates, m);
      final appliedRate = isActual
          ? baseRate
          : math.max(0.0, baseRate + simulator.floatingRateDeltaPercent);

      // 2. Mandatory obligations for month m.
      final principalPayment = m == termMonths
          ? remainingDebt
          : math.min(remainingDebt, basePrincipalPerMonth);
      final interestPayment = remainingDebt * (appliedRate / 100.0 / 12.0);

      double cardInstallmentPayment = 0.0;
      double cardConversionFeePayment = 0.0;
      for (final card in cardInstallments) {
        final cardStartMonth = AppFormatters.monthIndexFromStart(
          loanConfig.startDate,
          card.startDate,
        );
        final cardEndMonth = cardStartMonth + card.termMonths - 1;
        if (m >= cardStartMonth && m <= cardEndMonth) {
          cardInstallmentPayment += card.monthlyPayment;
        }
        if (m == cardStartMonth) {
          cardConversionFeePayment += card.oneTimeConversionFeeAmount;
        }
      }

      final maintenanceCost = loanConfig.monthlyMaintenance;
      final bodyInsuranceCost = m >= loanConfig.bodyInsuranceStartMonth
          ? loanConfig.bodyInsuranceMonthly
          : 0.0;
      double extraRecurringCost = 0.0;
      for (final cost in loanConfig.recurringCosts) {
        if (m >= cost.startMonth) {
          extraRecurringCost += cost.monthlyEquivalent;
        }
      }

      final totalRequiredPayment =
          principalPayment +
          interestPayment +
          cardInstallmentPayment +
          cardConversionFeePayment +
          maintenanceCost +
          bodyInsuranceCost +
          extraRecurringCost;

      // 3. Update Lump-Sum Payoff Fund for month m.
      double grossIncome = 0.0;
      double taxAmount = 0.0;
      double operatingExpenses = 0.0;
      double cashIn = 0.0;
      double monthlySurplus = 0.0;
      double directSavingsDelta = 0.0;
      double savingsInterestEarned = 0.0;
      bool monthHasActualCashData = false;

      if (isActual) {
        final monthLogs = savingsByMonth[monthKey] ?? const <SavingsLog>[];
        bool hasExplicitSurplusLog = false;
        double explicitSurplusTotal = 0.0;

        for (final log in monthLogs) {
          switch (log.type) {
            case SavingsLogType.deposit:
              directSavingsDelta += log.amount;
            case SavingsLogType.withdraw:
              directSavingsDelta -= log.amount;
            case SavingsLogType.monthlySurplus:
              hasExplicitSurplusLog = true;
              explicitSurplusTotal += log.amount;
          }
        }

        final snapshot = snapshotByMonth[monthKey];
        final monthTxs = txByMonth[monthKey] ?? const <TransactionRecord>[];

        if (snapshot != null) {
          monthHasActualCashData = true;
          cashIn = snapshot.actualCashIn;
          monthlySurplus = snapshot.monthlySurplus;
        } else if (monthTxs.isNotEmpty) {
          monthHasActualCashData = true;
          for (final tx in monthTxs) {
            if (tx.type == TransactionType.income) {
              grossIncome += tx.amount;
            } else {
              operatingExpenses += tx.amount;
            }
          }
          taxAmount = grossIncome * (loanConfig.taxRate / 100.0);
          cashIn = grossIncome - taxAmount - operatingExpenses;
          monthlySurplus = hasExplicitSurplusLog
              ? explicitSurplusTotal
              : (cashIn - totalRequiredPayment);
        } else if (hasExplicitSurplusLog) {
          monthHasActualCashData = true;
          monthlySurplus = explicitSurplusTotal;
          cashIn = totalRequiredPayment + monthlySurplus;
        }

        lumpSumFund += monthlySurplus + directSavingsDelta;

        if (m == currentMonthIndex && simulator.oneTimeLumpSumDeposit != 0) {
          lumpSumFund += simulator.oneTimeLumpSumDeposit;
          directSavingsDelta += simulator.oneTimeLumpSumDeposit;
        }
      } else {
        // Future projected month.
        final effectiveSavingsRate =
            simulator.savingsInterestRateOverride ??
            loanConfig.savingsInterestRate;
        if (lumpSumFund > 0 && effectiveSavingsRate > 0) {
          savingsInterestEarned =
              lumpSumFund * (effectiveSavingsRate / 100.0 / 12.0);
          lumpSumFund += savingsInterestEarned;
        }

        if (simulator.fixedMonthlySavingsOverride != null) {
          monthlySurplus =
              simulator.fixedMonthlySavingsOverride! +
              simulator.extraMonthlySavings;
          cashIn = totalRequiredPayment + monthlySurplus;
        } else {
          cashIn = projectedMonthlyNetIncome;
          monthlySurplus =
              (cashIn - totalRequiredPayment) + simulator.extraMonthlySavings;
        }
        lumpSumFund += monthlySurplus;
      }

      final totalMonthlySavingsAdded =
          monthlySurplus + directSavingsDelta + savingsInterestEarned;

      // 4. Reduce remaining loan principal.
      remainingDebt = math.max(0.0, remainingDebt - principalPayment);
      if (remainingDebt < 0.01) {
        remainingDebt = 0.0;
      }

      // 5. Check early lump-sum payoff condition.
      final prepaymentFeeRate = remainingDebt == 0.0
          ? 0.0
          : _resolvePrepaymentFeeRate(loanConfig.prepaymentFeeRules, m);
      final payoffAmountNeeded =
          remainingDebt * (1.0 + prepaymentFeeRate / 100.0);
      final isPayoffMonth = lumpSumFund >= payoffAmountNeeded;

      totalInterestPaid += interestPayment;

      schedule.add(
        MonthlyScheduleItem(
          monthIndex: m,
          monthKey: monthKey,
          date: monthDate,
          isActual: isActual,
          appliedAnnualRate: appliedRate,
          principalPayment: principalPayment,
          interestPayment: interestPayment,
          cardInstallmentPayment: cardInstallmentPayment,
          cardConversionFeePayment: cardConversionFeePayment,
          maintenanceCost: maintenanceCost,
          bodyInsuranceCost: bodyInsuranceCost,
          extraRecurringCost: extraRecurringCost,
          totalRequiredPayment: totalRequiredPayment,
          grossIncome: grossIncome,
          taxAmount: taxAmount,
          operatingExpenses: operatingExpenses,
          cashIn: cashIn,
          monthlySurplus: monthlySurplus,
          directSavingsDelta: directSavingsDelta,
          savingsInterestEarned: savingsInterestEarned,
          totalMonthlySavingsAdded: totalMonthlySavingsAdded,
          lumpSumFundBalance: lumpSumFund,
          remainingDebt: remainingDebt,
          prepaymentFeeRate: prepaymentFeeRate,
          payoffAmountNeeded: payoffAmountNeeded,
          isPayoffMonth: isPayoffMonth,
        ),
      );

      if (m == currentMonthIndex) {
        capturedCurrentMonth = true;
        currentSavingsBalance = lumpSumFund;
        currentPayoffTarget = payoffAmountNeeded;
        currentMonthCashIn = cashIn;
        currentMonthObligation = totalRequiredPayment;
        currentMonthExpectedSurplus = monthHasActualCashData
            ? monthlySurplus
            : (projectedMonthlyNetIncome - totalRequiredPayment);
      }

      if (isPayoffMonth) {
        estimatedPayoffMonth = m;
        estimatedPayoffDate = monthDate;
        finalLumpSumAmount = payoffAmountNeeded;
        if (!capturedCurrentMonth) {
          // Paid off prior to currentMonthIndex; reflect payoff snapshot as current status.
          capturedCurrentMonth = true;
          currentSavingsBalance = lumpSumFund;
          currentPayoffTarget = payoffAmountNeeded;
        }
        break;
      }
    }

    if (currentMonthIndex == 0 && schedule.isNotEmpty) {
      currentMonthObligation = schedule.first.totalRequiredPayment;
      currentMonthExpectedSurplus =
          projectedMonthlyNetIncome - currentMonthObligation;
    }

    final remainingNeededForPayoff = math.max(
      0.0,
      currentPayoffTarget - currentSavingsBalance,
    );
    final progressPercent = currentPayoffTarget <= 0
        ? 1.0
        : (currentSavingsBalance / currentPayoffTarget).clamp(0.0, 1.0);

    return _SimulationResult(
      estimatedPayoffMonth: estimatedPayoffMonth,
      estimatedPayoffDate: estimatedPayoffDate,
      currentMonthIndex: currentMonthIndex,
      currentSavingsBalance: currentSavingsBalance,
      currentPayoffTarget: currentPayoffTarget,
      remainingNeededForPayoff: remainingNeededForPayoff,
      progressPercent: progressPercent,
      currentMonthCashIn: currentMonthCashIn,
      currentMonthObligation: currentMonthObligation,
      currentMonthExpectedSurplus: currentMonthExpectedSurplus,
      totalInterestPaid: totalInterestPaid,
      finalLumpSumAmount: finalLumpSumAmount,
      projectedMonthlyNetIncomeUsed: projectedMonthlyNetIncome,
      monthlySchedule: schedule,
    );
  }

  double _resolveAnnualRate(
    List<InterestRateSchedule> sortedRates,
    int monthIndex,
  ) {
    if (sortedRates.isEmpty) return 0.0;
    double selectedRate = sortedRates.first.annualRate;
    for (final item in sortedRates) {
      if (item.effectiveMonth <= monthIndex) {
        selectedRate = item.annualRate;
      } else {
        break;
      }
    }
    return selectedRate;
  }

  double _resolvePrepaymentFeeRate(
    List<PrepaymentFeeRule> rules,
    int monthIndex,
  ) {
    for (final rule in rules) {
      if (rule.matchesMonth(monthIndex)) {
        return rule.feePercent;
      }
    }
    return 0.0;
  }

  double _computeProjectedMonthlyNetIncome({
    required LoanConfig loanConfig,
    required int currentMonthIndex,
    required Map<String, List<TransactionRecord>> txByMonth,
    required Map<String, MonthlySnapshot> snapshotByMonth,
  }) {
    final closedActualCashIns = <double>[];
    for (var m = currentMonthIndex - 1; m >= 1; m--) {
      final monthDate = AppFormatters.dateForMonthIndex(
        loanConfig.startDate,
        m,
      );
      final key = AppFormatters.monthKeyFromDate(monthDate);
      final snap = snapshotByMonth[key];
      if (snap != null && snap.actualCashIn > 0) {
        closedActualCashIns.add(snap.actualCashIn);
      } else {
        final txs = txByMonth[key];
        if (txs != null && txs.isNotEmpty) {
          final net = _computeNetCashInFromTransactions(
            txs,
            loanConfig.taxRate,
          );
          if (net > 0) {
            closedActualCashIns.add(net);
          }
        }
      }
      if (closedActualCashIns.length >= 3) break;
    }

    if (closedActualCashIns.isNotEmpty) {
      final sum = closedActualCashIns.fold<double>(0.0, (a, b) => a + b);
      return sum / closedActualCashIns.length;
    }

    // If no prior closed months yet, check current month snapshot or transactions
    // only if they already meet/exceed expected net income baseline (avoid
    // extrapolating a single day's ride as a full month's projected income).
    if (currentMonthIndex >= 1) {
      final curDate = AppFormatters.dateForMonthIndex(
        loanConfig.startDate,
        currentMonthIndex,
      );
      final curKey = AppFormatters.monthKeyFromDate(curDate);
      final curSnap = snapshotByMonth[curKey];
      if (curSnap != null && curSnap.actualCashIn > 0) {
        return curSnap.actualCashIn;
      }
      final curTxs = txByMonth[curKey];
      if (curTxs != null && curTxs.isNotEmpty) {
        final net = _computeNetCashInFromTransactions(
          curTxs,
          loanConfig.taxRate,
        );
        if (net >= loanConfig.expectedMonthlyNetIncome) {
          return net;
        }
      }
    }

    return loanConfig.expectedMonthlyNetIncome;
  }

  double _computeNetCashInFromTransactions(
    List<TransactionRecord> txs,
    double taxRatePercent,
  ) {
    double gross = 0.0;
    double expenses = 0.0;
    for (final tx in txs) {
      if (tx.type == TransactionType.income) {
        gross += tx.amount;
      } else {
        expenses += tx.amount;
      }
    }
    final tax = gross * (taxRatePercent / 100.0);
    return gross - tax - expenses;
  }
}

class _SimulationResult {
  const _SimulationResult({
    required this.estimatedPayoffMonth,
    required this.estimatedPayoffDate,
    required this.currentMonthIndex,
    required this.currentSavingsBalance,
    required this.currentPayoffTarget,
    required this.remainingNeededForPayoff,
    required this.progressPercent,
    required this.currentMonthCashIn,
    required this.currentMonthObligation,
    required this.currentMonthExpectedSurplus,
    required this.totalInterestPaid,
    required this.finalLumpSumAmount,
    required this.projectedMonthlyNetIncomeUsed,
    required this.monthlySchedule,
  });

  final int estimatedPayoffMonth;
  final DateTime estimatedPayoffDate;
  final int currentMonthIndex;
  final double currentSavingsBalance;
  final double currentPayoffTarget;
  final double remainingNeededForPayoff;
  final double progressPercent;
  final double currentMonthCashIn;
  final double currentMonthObligation;
  final double currentMonthExpectedSurplus;
  final double totalInterestPaid;
  final double finalLumpSumAmount;
  final double projectedMonthlyNetIncomeUsed;
  final List<MonthlyScheduleItem> monthlySchedule;
}
