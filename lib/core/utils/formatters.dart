import 'package:intl/intl.dart';

/// Pure Dart formatting and calendar math helpers for Car Payoff Tracker.
class AppFormatters {
  AppFormatters._();

  static final NumberFormat _vndNumberFormat = NumberFormat.decimalPattern(
    'vi_VN',
  );

  /// Formats an amount in Vietnamese Dong using dot thousand separators (e.g. `142.500.000 ₫`).
  static String formatVnd(double amount, {bool includeSign = false}) {
    final rounded = amount.round();
    final absFormatted = _vndNumberFormat.format(rounded.abs());
    if (rounded < 0) {
      return '-$absFormatted ₫';
    }
    if (includeSign && rounded > 0) {
      return '+$absFormatted ₫';
    }
    return '$absFormatted ₫';
  }

  /// Formats compact VND for chart axes and chips (e.g. `142,5 tr` or `468 tr`).
  static String formatVndCompact(double amount) {
    final abs = amount.abs();
    final sign = amount < 0 ? '-' : '';
    if (abs >= 1000000000) {
      final val = (abs / 1000000000).toStringAsFixed(2).replaceAll('.', ',');
      return '$sign$val tỷ';
    }
    if (abs >= 1000000) {
      final millions = abs / 1000000;
      final formatted = millions % 1 == 0
          ? millions.toStringAsFixed(0)
          : millions.toStringAsFixed(1).replaceAll('.', ',');
      return '$sign$formatted tr';
    }
    if (abs >= 1000) {
      final thousands = (abs / 1000).round();
      return '$sign${thousands}k';
    }
    return formatVnd(amount);
  }

  /// Formats percentage with comma decimal (e.g. `11,0%/năm` or `39,2%`).
  static String formatPercent(
    double value, {
    int decimals = 1,
    String suffix = '%',
    bool includeSign = false,
  }) {
    final fixed = value.abs().toStringAsFixed(decimals).replaceAll('.', ',');
    if (value < 0) return '-$fixed$suffix';
    if (includeSign && value > 0) return '+$fixed$suffix';
    return '$fixed$suffix';
  }

  /// Formats a date as `Tháng MM/YYYY` (e.g. `Tháng 03/2030`).
  static String formatMonthYear(DateTime date) {
    final m = date.month.toString().padLeft(2, '0');
    return 'Tháng $m/${date.year}';
  }

  /// Formats a date as `TMM/YYYY` (e.g. `T03/2030`).
  static String formatShortMonthYear(DateTime date) {
    final m = date.month.toString().padLeft(2, '0');
    return 'T$m/${date.year}';
  }

  /// Formats a date as `DD/MM/YYYY`.
  static String formatDate(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    return '$d/$m/${date.year}';
  }

  /// Returns canonical `YYYY-MM` key for [date].
  static String monthKeyFromDate(DateTime date) {
    final m = date.month.toString().padLeft(2, '0');
    return '${date.year}-$m';
  }

  /// Returns 1-based month index relative to [startDate]'s calendar month.
  /// Returns <= 0 when [targetDate] is in a calendar month prior to [startDate].
  static int monthIndexFromStart(DateTime startDate, DateTime targetDate) {
    return (targetDate.year - startDate.year) * 12 +
        (targetDate.month - startDate.month) +
        1;
  }

  /// Returns the first day of the calendar month corresponding to 1-based [monthIndex].
  static DateTime dateForMonthIndex(DateTime startDate, int monthIndex) {
    final zeroBasedMonth = (startDate.month - 1) + (monthIndex - 1);
    final yearOffset = zeroBasedMonth >= 0
        ? zeroBasedMonth ~/ 12
        : -((-zeroBasedMonth + 11) ~/ 12);
    final monthZeroBased = zeroBasedMonth - yearOffset * 12;
    return DateTime(startDate.year + yearOffset, monthZeroBased + 1, 1);
  }
}
