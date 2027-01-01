/// Default seed constants for VinFast Limo Green car loan & cashflow model.
class DefaultSeedConstants {
  DefaultSeedConstants._();

  static const String vehicleName = 'VinFast Limo Green';
  static const double principal = 468000000;
  static const int termMonths = 96;
  static const double year1AnnualRate = 11.0;
  static const double year2PlusAnnualRate = 15.4;

  static const String cardName = 'TPBank EVO';
  static const double cardTotalAmount = 56000000;
  static const int cardTermMonths = 12;
  static const double cardDefaultConversionFeePercent = 6.99;

  static const double taxRatePercent = 4.5;
  static const double monthlyMaintenance = 1700000;
  static const double bodyInsuranceMonthly = 850000;
  static const int bodyInsuranceStartMonth = 25;
  static const double savingsInterestRatePercent = 5.0;
  static const double initialSavings = 0;
  static const double defaultExpectedMonthlyNetIncome = 22000000;

  /// VPBank default early prepayment fee rules by loan year.
  static const List<Map<String, num>> defaultPrepaymentFeeRules = [
    {'from_month': 1, 'to_month': 12, 'fee_percent': 3.0},
    {'from_month': 13, 'to_month': 24, 'fee_percent': 2.0},
    {'from_month': 25, 'to_month': 36, 'fee_percent': 1.0},
    {'from_month': 37, 'to_month': 96, 'fee_percent': 0.0},
  ];

  static const List<String> incomeCategories = [
    'Xanh SM Platform',
    'Grab',
    'Be',
    'Khách ngoài',
  ];

  static const List<String> expenseCategories = [
    'Sạc điện',
    'Rửa xe & Vệ sinh',
    'Bảo dưỡng phát sinh',
    'Cầu đường & Bãi xe',
    'Chi phí khác',
  ];

  static const List<({String name, double amount, bool isYearly})>
  recurringCostPresets = [
    (name: 'Đăng kiểm', amount: 340000, isYearly: true),
    (name: 'Phí đường bộ', amount: 1560000, isYearly: true),
    (name: 'BH TNDS bắt buộc', amount: 873400, isYearly: true),
    (name: 'Gửi xe cố định', amount: 1000000, isYearly: false),
    (name: 'Bảo dưỡng định kỳ', amount: 2400000, isYearly: true),
  ];

  static const List<
    ({
      String name,
      List<({int startMinutes, int endMinutes})> slots,
      List<int> daysOfWeek,
    })
  >
  freeChargingPresets = [
    (
      name: 'V-Green miễn phí đêm',
      slots: [(startMinutes: 22 * 60, endMinutes: 6 * 60)],
      daysOfWeek: [1, 2, 3, 4, 5, 6, 7],
    ),
    (
      name: 'V-Green miễn phí cả ngày',
      slots: [(startMinutes: 0, endMinutes: 1440)],
      daysOfWeek: [1, 2, 3, 4, 5, 6, 7],
    ),
    (
      name: 'Khung giờ thấp điểm',
      slots: [
        (startMinutes: 11 * 60, endMinutes: 14 * 60),
        (startMinutes: 22 * 60, endMinutes: 6 * 60),
      ],
      daysOfWeek: [1, 2, 3, 4, 5],
    ),
  ];
}
