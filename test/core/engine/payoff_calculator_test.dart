import 'package:car_payoff_tracker/core/models/models.dart';
import 'package:car_payoff_tracker/core/engine/payoff_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const calculator = PayoffCalculator();
  final startDate = DateTime(2026, 12, 1);

  LoanConfig buildDefaultLoan({
    double initialSavings = 0.0,
    double expectedMonthlyNetIncome = 22000000.0,
    double savingsInterestRate = 5.0,
  }) {
    return LoanConfig.defaultVinFastLimoGreen(
      startDate: startDate,
    ).copyWith(
      initialSavings: initialSavings,
      expectedMonthlyNetIncome: expectedMonthlyNetIncome,
      savingsInterestRate: savingsInterestRate,
    );
  }

  List<InterestRateSchedule> buildDefaultRates() =>
      InterestRateSchedule.defaultSchedules(loanConfigId: 'default-loan');

  List<CardInstallment> buildDefaultCards() => [
    CardInstallment.defaultTpBankEvo(startDate: startDate),
  ];

  group('PayoffCalculator', () {
    test(
      '1. Default VinFast Limo Green seed schedule & obligations match spec',
      () {
        final loan = buildDefaultLoan();
        final projection = calculator.calculate(
          loanConfig: loan,
          interestRates: buildDefaultRates(),
          cardInstallments: buildDefaultCards(),
          asOfDate: DateTime(2026, 12, 5),
        );

        expect(projection.currentMonthIndex, 1);
        expect(projection.estimatedPayoffMonth, lessThan(96));
        expect(projection.monthsSavedVsTerm, greaterThan(0));
        expect(projection.monthsSavedOrDelayed, 0);

        final m1 = projection.monthlySchedule.first;
        expect(m1.monthIndex, 1);
        expect(m1.isActual, isTrue);
        expect(m1.appliedAnnualRate, 11.0);
        expect(m1.principalPayment, closeTo(4875000.0, 0.01));
        expect(m1.interestPayment, closeTo(4290000.0, 0.01));
        expect(m1.cardInstallmentPayment, closeTo(56000000.0 / 12.0, 0.01));
        expect(m1.cardConversionFeePayment, closeTo(56000000.0 * 0.0699, 0.01));
        expect(m1.maintenanceCost, 1700000.0);
        expect(m1.bodyInsuranceCost, 0.0);
        expect(
          m1.totalRequiredPayment,
          closeTo(
            4875000.0 + 4290000.0 + (56000000.0 / 12.0) + 3914400.0 + 1700000.0,
            0.01,
          ),
        );

        final m13 = projection.monthlySchedule.firstWhere(
          (e) => e.monthIndex == 13,
        );
        expect(m13.isActual, isFalse);
        expect(m13.appliedAnnualRate, 15.4);
        expect(m13.cardInstallmentPayment, 0.0);
        expect(m13.cardConversionFeePayment, 0.0);

        final m25 = projection.monthlySchedule.firstWhere(
          (e) => e.monthIndex == 25,
        );
        expect(m25.bodyInsuranceCost, 850000.0);

        final last = projection.monthlySchedule.last;
        expect(last.isPayoffMonth, isTrue);
        expect(last.lumpSumFundBalance, greaterThanOrEqualTo(last.payoffAmountNeeded));
        expect(projection.finalLumpSumAmount, closeTo(last.payoffAmountNeeded, 0.01));
      },
    );

    test('2. Multiple floating interest rate milestones pick latest <= m', () {
      final loan = buildDefaultLoan(expectedMonthlyNetIncome: 12000000);
      final rates = [
        const InterestRateSchedule(
          id: 'r1',
          loanConfigId: 'default-loan',
          userId: 'u1',
          effectiveMonth: 1,
          annualRate: 10.0,
        ),
        const InterestRateSchedule(
          id: 'r7',
          loanConfigId: 'default-loan',
          userId: 'u1',
          effectiveMonth: 7,
          annualRate: 13.5,
        ),
        const InterestRateSchedule(
          id: 'r19',
          loanConfigId: 'default-loan',
          userId: 'u1',
          effectiveMonth: 19,
          annualRate: 16.0,
        ),
        const InterestRateSchedule(
          id: 'r31',
          loanConfigId: 'default-loan',
          userId: 'u1',
          effectiveMonth: 31,
          annualRate: 12.5,
        ),
      ];

      final projection = calculator.calculate(
        loanConfig: loan,
        interestRates: rates,
        asOfDate: DateTime(2026, 12, 5),
      );

      double rateAt(int month) => projection.monthlySchedule
          .firstWhere((e) => e.monthIndex == month)
          .appliedAnnualRate;

      expect(rateAt(1), 10.0);
      expect(rateAt(6), 10.0);
      expect(rateAt(7), 13.5);
      expect(rateAt(18), 13.5);
      expect(rateAt(19), 16.0);
      expect(rateAt(30), 16.0);
      expect(rateAt(31), 12.5);
    });

    test(
      '3. Direct deposit into savings fund immediately increases balance & shortens payoff',
      () {
        final loan = buildDefaultLoan(initialSavings: 20000000);
        final baseline = calculator.calculate(
          loanConfig: loan,
          interestRates: buildDefaultRates(),
          cardInstallments: buildDefaultCards(),
          asOfDate: DateTime(2026, 12, 5),
        );

        final withDeposit = calculator.calculate(
          loanConfig: loan,
          interestRates: buildDefaultRates(),
          cardInstallments: buildDefaultCards(),
          savingsLogs: [
            SavingsLog(
              id: 's1',
              userId: 'local-user',
              date: DateTime(2026, 12, 5),
              type: SavingsLogType.deposit,
              amount: 45000000,
              note: 'Nạp thêm từ tiền tích lũy',
            ),
          ],
          asOfDate: DateTime(2026, 12, 5),
        );

        expect(withDeposit.currentSavingsBalance, closeTo(65000000, 0.01));
        expect(
          withDeposit.remainingNeededForPayoff,
          lessThan(baseline.remainingNeededForPayoff),
        );
        expect(
          withDeposit.estimatedPayoffMonth,
          lessThan(baseline.estimatedPayoffMonth),
        );
        expect(withDeposit.monthsSavedOrDelayed, greaterThan(0));
      },
    );

    test(
      '4. Direct withdrawal from savings fund immediately reduces balance & delays payoff',
      () {
        final loan = buildDefaultLoan(initialSavings: 80000000);
        final baseline = calculator.calculate(
          loanConfig: loan,
          interestRates: buildDefaultRates(),
          cardInstallments: buildDefaultCards(),
          asOfDate: DateTime(2026, 12, 5),
        );

        final withWithdraw = calculator.calculate(
          loanConfig: loan,
          interestRates: buildDefaultRates(),
          cardInstallments: buildDefaultCards(),
          savingsLogs: [
            SavingsLog(
              id: 'w1',
              userId: 'local-user',
              date: DateTime(2026, 12, 5),
              type: SavingsLogType.withdraw,
              amount: 50000000,
              note: 'Rút xử lý việc gia đình',
            ),
          ],
          asOfDate: DateTime(2026, 12, 5),
        );

        expect(withWithdraw.currentSavingsBalance, closeTo(30000000, 0.01));
        expect(
          withWithdraw.remainingNeededForPayoff,
          greaterThan(baseline.remainingNeededForPayoff),
        );
        expect(
          withWithdraw.estimatedPayoffMonth,
          greaterThan(baseline.estimatedPayoffMonth),
        );
        expect(withWithdraw.monthsSavedOrDelayed, lessThan(0));
      },
    );

    test(
      '5. Actual high-income surplus month pushes net cash after 4.5% tax into fund & shortens payoff',
      () {
        final loan = buildDefaultLoan(initialSavings: 10000000);
        final baseline = calculator.calculate(
          loanConfig: loan,
          interestRates: buildDefaultRates(),
          cardInstallments: buildDefaultCards(),
          asOfDate: DateTime(2027, 1, 5),
        );

        final withSurplus = calculator.calculate(
          loanConfig: loan,
          interestRates: buildDefaultRates(),
          cardInstallments: buildDefaultCards(),
          transactions: [
            TransactionRecord(
              id: 't1',
              userId: 'local-user',
              date: DateTime(2026, 12, 10),
              type: TransactionType.income,
              category: 'Xanh SM Platform',
              amount: 45000000,
            ),
            TransactionRecord(
              id: 't2',
              userId: 'local-user',
              date: DateTime(2026, 12, 12),
              type: TransactionType.expense,
              category: 'Sạc điện',
              amount: 1500000,
            ),
          ],
          asOfDate: DateTime(2027, 1, 5),
        );

        // Net cash = 45M * (1 - 0.045) - 1.5M = 41,475,000
        final m1 = withSurplus.monthlySchedule.first;
        expect(m1.grossIncome, 45000000.0);
        expect(m1.taxAmount, closeTo(2025000.0, 0.01));
        expect(m1.cashIn, closeTo(41475000.0, 0.01));
        expect(m1.monthlySurplus, greaterThan(0));
        expect(
          withSurplus.estimatedPayoffMonth,
          lessThan(baseline.estimatedPayoffMonth),
        );
      },
    );

    test(
      '6. Actual deficit month deducts shortfall from LumpSumFund & delays payoff',
      () {
        final loan = buildDefaultLoan(initialSavings: 50000000);
        final baseline = calculator.calculate(
          loanConfig: loan,
          interestRates: buildDefaultRates(),
          cardInstallments: buildDefaultCards(),
          asOfDate: DateTime(2026, 12, 15),
        );

        final withDeficit = calculator.calculate(
          loanConfig: loan,
          interestRates: buildDefaultRates(),
          cardInstallments: buildDefaultCards(),
          transactions: [
            TransactionRecord(
              id: 't-low',
              userId: 'local-user',
              date: DateTime(2026, 12, 10),
              type: TransactionType.income,
              category: 'Grab',
              amount: 4000000,
            ),
            TransactionRecord(
              id: 't-exp',
              userId: 'local-user',
              date: DateTime(2026, 12, 11),
              type: TransactionType.expense,
              category: 'Bảo dưỡng phát sinh',
              amount: 2000000,
            ),
          ],
          asOfDate: DateTime(2026, 12, 15),
        );

        final m1 = withDeficit.monthlySchedule.first;
        expect(m1.monthlySurplus, lessThan(0));
        expect(
          withDeficit.currentSavingsBalance,
          lessThan(50000000.0),
        );
        expect(
          withDeficit.estimatedPayoffMonth,
          greaterThan(baseline.estimatedPayoffMonth),
        );
      },
    );

    test(
      '7. Zero compounding savings interest when LumpSumFund <= 0, positive when > 0',
      () {
        final loan = buildDefaultLoan(
          initialSavings: 0,
          expectedMonthlyNetIncome: 12000000, // lower than M1..M12 obligations
          savingsInterestRate: 6.0,
        );
        final projection = calculator.calculate(
          loanConfig: loan,
          interestRates: buildDefaultRates(),
          cardInstallments: buildDefaultCards(),
          asOfDate: DateTime(2026, 12, 5),
        );

        // Month 2 has negative lumpSumFund after deficit in Month 2 -> 0 savings interest.
        final negativeFutureMonths = projection.monthlySchedule.where(
          (m) => !m.isActual && m.lumpSumFundBalance <= 0,
        );
        // Check specifically any future month where starting fund was <= 0
        for (var i = 1; i < projection.monthlySchedule.length; i++) {
          final prev = projection.monthlySchedule[i - 1];
          final curr = projection.monthlySchedule[i];
          if (!curr.isActual && prev.lumpSumFundBalance <= 0) {
            expect(curr.savingsInterestEarned, 0.0);
          }
          if (!curr.isActual && prev.lumpSumFundBalance > 0) {
            expect(curr.savingsInterestEarned, greaterThan(0.0));
          }
        }
        expect(negativeFutureMonths, isNotNull);
      },
    );

    test('8. What-if Simulator parameters dynamically stretch or shrink payoff', () {
      final loan = buildDefaultLoan(initialSavings: 30000000);
      final rates = buildDefaultRates();
      final cards = buildDefaultCards();
      final asOf = DateTime(2026, 12, 5);

      final base = calculator.calculate(
        loanConfig: loan,
        interestRates: rates,
        cardInstallments: cards,
        asOfDate: asOf,
      );

      final extraMonthly = calculator.calculate(
        loanConfig: loan,
        interestRates: rates,
        cardInstallments: cards,
        simulator: const SimulatorParams(extraMonthlySavings: 4000000),
        asOfDate: asOf,
        baselinePayoffMonthOverride: base.estimatedPayoffMonth,
      );
      expect(extraMonthly.estimatedPayoffMonth, lessThan(base.estimatedPayoffMonth));
      expect(extraMonthly.monthsSavedOrDelayed, greaterThan(0));

      final lumpSumBoost = calculator.calculate(
        loanConfig: loan,
        interestRates: rates,
        cardInstallments: cards,
        simulator: const SimulatorParams(oneTimeLumpSumDeposit: 80000000),
        asOfDate: asOf,
        baselinePayoffMonthOverride: base.estimatedPayoffMonth,
      );
      expect(lumpSumBoost.estimatedPayoffMonth, lessThan(base.estimatedPayoffMonth));
      expect(lumpSumBoost.currentSavingsBalance, closeTo(110000000, 0.01));

      final rateHike = calculator.calculate(
        loanConfig: loan,
        interestRates: rates,
        cardInstallments: cards,
        simulator: const SimulatorParams(floatingRateDeltaPercent: 3.0),
        asOfDate: asOf,
        baselinePayoffMonthOverride: base.estimatedPayoffMonth,
      );
      expect(rateHike.estimatedPayoffMonth, greaterThan(base.estimatedPayoffMonth));
      expect(rateHike.monthsSavedOrDelayed, lessThan(0));

      final zeroSavingsYield = calculator.calculate(
        loanConfig: loan,
        interestRates: rates,
        cardInstallments: cards,
        simulator: const SimulatorParams(savingsInterestRateOverride: 0.0),
        asOfDate: asOf,
      );
      final highSavingsYield = calculator.calculate(
        loanConfig: loan,
        interestRates: rates,
        cardInstallments: cards,
        simulator: const SimulatorParams(savingsInterestRateOverride: 10.0),
        asOfDate: asOf,
      );
      expect(
        highSavingsYield.estimatedPayoffMonth,
        lessThanOrEqualTo(zeroSavingsYield.estimatedPayoffMonth),
      );
    });

    test('9. Edge cases: day-0 immediate payoff, full-term fallback, anti-double-count', () {
      // Case A: Initial savings already covers principal + 3% fee prior to Month 1
      final richLoan = buildDefaultLoan(initialSavings: 500000000);
      final day0Payoff = calculator.calculate(
        loanConfig: richLoan,
        interestRates: buildDefaultRates(),
        asOfDate: DateTime(2026, 11, 20), // prior to startDate 2026-12-01
      );
      expect(day0Payoff.estimatedPayoffMonth, 0);
      expect(day0Payoff.remainingNeededForPayoff, 0.0);
      expect(day0Payoff.progressPercent, 1.0);

      // Case B: Very low expected income cannot finish early -> runs full 96 months
      final lowIncomeLoan = buildDefaultLoan(
        initialSavings: 0,
        expectedMonthlyNetIncome: 5000000,
      );
      final fullTerm = calculator.calculate(
        loanConfig: lowIncomeLoan,
        interestRates: buildDefaultRates(),
        cardInstallments: buildDefaultCards(),
        asOfDate: DateTime(2026, 12, 5),
      );
      expect(fullTerm.estimatedPayoffMonth, 96);
      expect(fullTerm.monthlySchedule.length, 96);
      expect(fullTerm.monthlySchedule.last.remainingDebt, 0.0);

      // Case C: Anti-double-count when both transactions and monthly_surplus exist in month 1
      final txOnly = calculator.calculate(
        loanConfig: buildDefaultLoan(),
        interestRates: buildDefaultRates(),
        transactions: [
          TransactionRecord(
            id: 'tx1',
            userId: 'u1',
            date: DateTime(2026, 12, 5),
            type: TransactionType.income,
            category: 'Xanh SM Platform',
            amount: 25000000,
          ),
        ],
        asOfDate: DateTime(2026, 12, 10),
      );

      final withExplicitSurplus = calculator.calculate(
        loanConfig: buildDefaultLoan(),
        interestRates: buildDefaultRates(),
        transactions: [
          TransactionRecord(
            id: 'tx1',
            userId: 'u1',
            date: DateTime(2026, 12, 5),
            type: TransactionType.income,
            category: 'Xanh SM Platform',
            amount: 25000000,
          ),
        ],
        savingsLogs: [
          SavingsLog(
            id: 'sl1',
            userId: 'u1',
            date: DateTime(2026, 12, 28),
            type: SavingsLogType.monthlySurplus,
            amount: 12000000,
          ),
        ],
        asOfDate: DateTime(2026, 12, 10),
      );
      // Must equal 12,000,000 exactly (not computed surplus + 12,000,000).
      expect(withExplicitSurplus.currentSavingsBalance, 12000000.0);
      expect(
        withExplicitSurplus.currentSavingsBalance,
        isNot(txOnly.currentSavingsBalance + 12000000.0),
      );
    });

    test('10. Freezed JSON roundtrip uses Supabase snake_case & YYYY-MM-DD', () {
      final loan = buildDefaultLoan(initialSavings: 25000000);
      final loanJson = loan.toJson();
      expect(loanJson['vehicle_name'], 'VinFast Limo Green');
      expect(loanJson['term_months'], 96);
      expect(loanJson['start_date'], '2026-12-01');
      expect(loanJson['initial_savings'], 25000000.0);
      expect(LoanConfig.fromJson(loanJson), loan);

      final rate = InterestRateSchedule.defaultSchedules(
        loanConfigId: 'l1',
      ).first;
      final rateJson = rate.toJson();
      expect(rateJson['effective_month'], 1);
      expect(rateJson['annual_rate'], 11.0);
      expect(InterestRateSchedule.fromJson(rateJson), rate);

      final card = buildDefaultCards().first;
      final cardJson = card.toJson();
      expect(cardJson['conversion_fee'], 6.99);
      expect(CardInstallment.fromJson(cardJson), card);

      final tx = TransactionRecord(
        id: 't1',
        userId: 'u1',
        date: DateTime(2026, 12, 5),
        type: TransactionType.income,
        category: 'Xanh SM Platform',
        amount: 1450000,
      );
      final txJson = tx.toJson();
      expect(txJson['date'], '2026-12-05');
      expect(TransactionRecord.fromJson(txJson), tx);

      final log = SavingsLog(
        id: 's1',
        userId: 'u1',
        date: DateTime(2026, 12, 5),
        type: SavingsLogType.monthlySurplus,
        amount: 9268000,
      );
      final logJson = log.toJson();
      expect(logJson['type'], 'monthly_surplus');
      expect(SavingsLog.fromJson(logJson), log);

      const snap = MonthlySnapshot(
        id: 'm1',
        userId: 'u1',
        monthKey: '2026-12',
        actualCashIn: 24800000,
        actualObligation: 15532000,
        monthlySurplus: 9268000,
        actualSavingsBalance: 9268000,
        remainingDebt: 463125000,
      );
      final snapJson = snap.toJson();
      expect(snapJson['month_key'], '2026-12');
      expect(MonthlySnapshot.fromJson(snapJson), snap);
    });

    test(
      '11. Empty cards, empty prepayment rules, and zero income calculate cleanly without NaN',
      () {
        final emptyConfig = LoanConfig(
          id: 'l-clean',
          userId: 'u-clean',
          vehicleName: 'Xe mới',
          principal: 240000000,
          termMonths: 48,
          prepaymentFeeRules: const [],
          startDate: DateTime(2026, 12, 1),
          monthlyMaintenance: 0,
          bodyInsuranceMonthly: 0,
          bodyInsuranceStartMonth: 25,
          taxRate: 0,
          savingsInterestRate: 0,
          initialSavings: 0,
          expectedMonthlyNetIncome: 0,
        );

        final projection = calculator.calculate(
          loanConfig: emptyConfig,
          interestRates: const [
            InterestRateSchedule(
              id: 'r1',
              loanConfigId: 'l-clean',
              userId: 'u-clean',
              effectiveMonth: 1,
              annualRate: 9.0,
            ),
          ],
          asOfDate: DateTime(2026, 12, 5),
        );

        expect(projection.estimatedPayoffMonth, 48);
        expect(projection.currentSavingsBalance, 0.0);
        expect(projection.monthlySchedule.length, 48);
        expect(projection.monthlySchedule.last.remainingDebt, 0.0);
      },
    );

    test(
      '12. Recurring monthly/yearly costs spread yearly /12 & respect startMonth',
      () {
        final loan = buildDefaultLoan().copyWith(
          recurringCosts: const [
            RecurringCostItem(
              id: 'rc-y',
              name: 'Phí đường bộ',
              amount: 1200000,
              frequency: CostFrequency.yearly,
              startMonth: 1,
            ),
            RecurringCostItem(
              id: 'rc-m',
              name: 'Gửi xe',
              amount: 500000,
              frequency: CostFrequency.monthly,
              startMonth: 3,
            ),
          ],
        );

        final base = calculator.calculate(
          loanConfig: buildDefaultLoan(),
          interestRates: buildDefaultRates(),
          cardInstallments: buildDefaultCards(),
          asOfDate: DateTime(2026, 12, 5),
        );
        final withCosts = calculator.calculate(
          loanConfig: loan,
          interestRates: buildDefaultRates(),
          cardInstallments: buildDefaultCards(),
          asOfDate: DateTime(2026, 12, 5),
        );

        final m1Base = base.monthlySchedule[0];
        final m1 = withCosts.monthlySchedule[0];
        expect(m1.extraRecurringCost, closeTo(100000.0, 0.01));
        expect(
          m1.totalRequiredPayment,
          closeTo(m1Base.totalRequiredPayment + 100000.0, 0.01),
        );

        final m3Base = base.monthlySchedule[2];
        final m3 = withCosts.monthlySchedule[2];
        expect(m3.extraRecurringCost, closeTo(600000.0, 0.01));
        expect(
          m3.totalRequiredPayment,
          closeTo(m3Base.totalRequiredPayment + 600000.0, 0.01),
        );

        // JSON snake_case roundtrip for LoanConfig.recurringCosts and ChargingLog
        final loanJson = loan.toJson();
        expect(loanJson['recurring_costs'], isA<List<dynamic>>());
        expect(LoanConfig.fromJson(loanJson), loan);

        final charge = ChargingLog(
          id: 'ch-1',
          userId: 'u1',
          date: DateTime(2026, 12, 30),
          startPercent: 20,
          endPercent: 85,
          chargeType: ChargeType.ac,
          cost: 0,
          note: 'V-Green',
        );
        final chargeJson = charge.toJson();
        expect(chargeJson['start_percent'], 20);
        expect(chargeJson['end_percent'], 85);
        expect(chargeJson['charge_type'], 'ac');
        expect(ChargingLog.fromJson(chargeJson), charge);
      },
    );
  });
}
