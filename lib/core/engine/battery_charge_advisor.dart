import 'dart:math' as math;

import '../models/charging_log.dart';

enum BatteryAdviceStatus { optimal, balanceNeeded, caution }

class BatteryChargeAdvice {
  const BatteryChargeAdvice({
    required this.recommendedTargetPercent,
    required this.recommendedMinPercent,
    required this.preferredChargeType,
    required this.status,
    required this.headline,
    required this.summary,
    required this.reasons,
    required this.weeklyChargeCount,
    required this.monthlyChargeCount,
    required this.weeklyDcCount,
    required this.monthlyDcRatio,
    required this.daysSinceLastFull,
    required this.sessionsSinceLastFull,
    required this.lastSession,
    required this.careScore,
  });

  final int recommendedTargetPercent;
  final int recommendedMinPercent;
  final ChargeType? preferredChargeType;
  final BatteryAdviceStatus status;
  final String headline;
  final String summary;
  final List<String> reasons;
  final int weeklyChargeCount;
  final int monthlyChargeCount;
  final int weeklyDcCount;
  final double monthlyDcRatio;
  final int? daysSinceLastFull;
  final int sessionsSinceLastFull;
  final ChargingLog? lastSession;
  final int? careScore;
}

/// Pure Dart adaptive charge-limit advisor tuned for LFP EV batteries.
///
/// Considers weekly/monthly charging frequency, AC/DC mix, recent deep
/// discharges, and last-session state of charge to recommend a dynamic target
/// (`70%`–`90%` daily, or `100%` AC when LFP cell balancing is due).
class BatteryChargeAdvisor {
  const BatteryChargeAdvisor();

  BatteryChargeAdvice recommend(
    List<ChargingLog> logs, {
    DateTime? asOfDate,
  }) {
    final now = asOfDate ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (logs.isEmpty) {
      return const BatteryChargeAdvice(
        recommendedTargetPercent: 85,
        recommendedMinPercent: 25,
        preferredChargeType: null,
        status: BatteryAdviceStatus.optimal,
        headline: 'Mốc khởi điểm an toàn 85%',
        summary:
            'Chưa có lịch sử sạc. Ghi nhận vài phiên sạc để app tự tinh chỉnh ngưỡng % tối ưu theo thói quen chạy xe.',
        reasons: [
          'Pin LFP bền nhất khi sạc đều quanh 25%–85% trong ngày.',
          'Mỗi ~10 ngày hoặc 7–8 phiên nên sạc chậm AC lên 100% để cân bằng cell.',
        ],
        weeklyChargeCount: 0,
        monthlyChargeCount: 0,
        weeklyDcCount: 0,
        monthlyDcRatio: 0.0,
        daysSinceLastFull: null,
        sessionsSinceLastFull: 0,
        lastSession: null,
        careScore: null,
      );
    }

    final sorted = [...logs]..sort(_compareLogsDesc);

    final weeklyLogs = <ChargingLog>[];
    final monthlyLogs = <ChargingLog>[];
    for (final log in sorted) {
      final diffDays = today.difference(_dateOnly(log.date)).inDays;
      if (diffDays >= 0 && diffDays <= 6) weeklyLogs.add(log);
      if (diffDays >= 0 && diffDays <= 29) monthlyLogs.add(log);
    }

    final lastSession = sorted.firstWhere(
      (log) => !_dateOnly(log.date).isAfter(today),
      orElse: () => sorted.first,
    );

    final lastFullIndex = sorted.indexWhere((log) => log.endPercent >= 98);
    final lastFull = lastFullIndex >= 0 ? sorted[lastFullIndex] : null;
    final daysSinceLastFull = lastFull == null
        ? null
        : math.max(0, today.difference(_dateOnly(lastFull.date)).inDays);
    final sessionsSinceLastFull =
        lastFull == null ? sorted.length : lastFullIndex;
    final daysSinceOldest = math.max(
      0,
      today.difference(_dateOnly(sorted.last.date)).inDays,
    );

    final weeklyDcCount =
        weeklyLogs.where((l) => l.chargeType == ChargeType.dc).length;
    final monthlyDcCount =
        monthlyLogs.where((l) => l.chargeType == ChargeType.dc).length;
    final monthlyDcRatio =
        monthlyLogs.isEmpty ? 0.0 : monthlyDcCount / monthlyLogs.length;
    final weeklyHighCharges =
        weeklyLogs.where((l) => l.endPercent >= 90).length;
    final deepDischargeCountMonth =
        monthlyLogs.where((l) => l.startPercent < 20).length;
    final severeDeepDischargeMonth =
        monthlyLogs.where((l) => l.startPercent < 15).length;

    final recommendedMinPercent =
        (weeklyLogs.length >= 6 || deepDischargeCountMonth >= 2) ? 25 : 20;

    final careScore = monthlyLogs.length >= 2
        ? _computeCareScore(
            weeklyHighCharges: weeklyHighCharges,
            daysSinceLastFull: daysSinceLastFull,
            severeDeepDischargeMonth: severeDeepDischargeMonth,
            monthlyCount: monthlyLogs.length,
            monthlyDcRatio: monthlyDcRatio,
          )
        : null;

    final lastLabel = _formatSessionLabel(lastSession);

    final isBalanceDue =
        lastSession.endPercent < 95 &&
        ((lastFull == null && (sorted.length >= 5 || daysSinceOldest >= 7)) ||
            (daysSinceLastFull != null && daysSinceLastFull >= 10) ||
            (daysSinceLastFull != null &&
                daysSinceLastFull >= 7 &&
                sessionsSinceLastFull >= 5) ||
            sessionsSinceLastFull >= 8);

    if (isBalanceDue) {
      final balanceReason = daysSinceLastFull != null
          ? 'Đã $daysSinceLastFull ngày ($sessionsSinceLastFull lần sạc) chưa cân bằng cell 100%.'
          : 'Đã qua $sessionsSinceLastFull lần sạc ($daysSinceOldest ngày) chưa ghi nhận mốc đầy 100%.';

      return BatteryChargeAdvice(
        recommendedTargetPercent: 100,
        recommendedMinPercent: recommendedMinPercent,
        preferredChargeType: ChargeType.ac,
        status: BatteryAdviceStatus.balanceNeeded,
        headline: 'Nên sạc 100% bằng AC để cân bằng cell',
        summary:
            'Đã đến chu kỳ hiệu chuẩn BMS cho pin LFP. Ưu tiên sạc chậm AC đến 100% rồi đi ngay.',
        reasons: [
          balanceReason,
          'Lần gần nhất: $lastLabel · Tuần này ${weeklyLogs.length} lần, tháng này ${monthlyLogs.length} lần.',
          'Không để xe nằm yên lâu ở mức 100% dưới trời nóng.',
        ],
        weeklyChargeCount: weeklyLogs.length,
        monthlyChargeCount: monthlyLogs.length,
        weeklyDcCount: weeklyDcCount,
        monthlyDcRatio: monthlyDcRatio,
        daysSinceLastFull: daysSinceLastFull,
        sessionsSinceLastFull: sessionsSinceLastFull,
        lastSession: lastSession,
        careScore: careScore,
      );
    }

    var target = 85;
    final signalNotes = <String>[];

    // Last session signal
    if (lastSession.endPercent >= 98) {
      target -= 10;
      signalNotes.add('Vừa sạc đầy $lastLabel → hạ trần để giảm áp lực pin.');
    } else if (lastSession.endPercent >= 90) {
      target -= 5;
      signalNotes.add('Lần trước sạc cao $lastLabel → lần này sạc dịu hơn.');
    } else if (lastSession.endPercent <= 70 && weeklyLogs.length <= 2) {
      target += 5;
      signalNotes.add('Lần trước sạc thấp $lastLabel và tần suất thưa.');
    }
    if (lastSession.startPercent < 15 &&
        lastSession.chargeType == ChargeType.dc) {
      target -= 5;
      signalNotes.add(
        'Phiên gần nhất cạn sâu (${lastSession.startPercent}%) rồi sạc nhanh DC.',
      );
    }

    // Weekly frequency signal
    if (weeklyLogs.length >= 7) {
      target -= 5;
      signalNotes.add('Tuần này sạc dày (${weeklyLogs.length} lần/7 ngày).');
    } else if (weeklyLogs.length <= 2) {
      target += 5;
    }

    // Monthly frequency & DC ratio signal
    if (monthlyLogs.length >= 22 ||
        (monthlyLogs.length >= 4 && monthlyDcRatio >= 0.70)) {
      target -= 5;
      final dcPct = (monthlyDcRatio * 100).round();
      signalNotes.add(
        'Tháng này ${monthlyLogs.length} lần (DC chiếm $dcPct%) → ưu tiên giảm nhiệt.',
      );
    } else if (monthlyLogs.length >= 3 &&
        monthlyDcRatio <= 0.25 &&
        lastSession.endPercent < 98) {
      target += 5;
    }

    // Weekly high-charge clustering
    if (weeklyHighCharges >= 2) {
      target -= 5;
      signalNotes.add('Đã có $weeklyHighCharges lần sạc ≥90% trong 7 ngày qua.');
    }

    target = ((target.clamp(70, 90)) / 5).round() * 5;

    final preferredChargeType =
        (weeklyDcCount >= 4 || (monthlyLogs.length >= 4 && monthlyDcRatio >= 0.65))
            ? ChargeType.ac
            : null;

    final status =
        (target <= 75 &&
                (weeklyDcCount >= 4 ||
                    weeklyHighCharges >= 2 ||
                    deepDischargeCountMonth >= 2))
            ? BatteryAdviceStatus.caution
            : BatteryAdviceStatus.optimal;

    final reasons = <String>[
      if (signalNotes.isNotEmpty) signalNotes.first,
      if (signalNotes.length > 1) signalNotes[1],
      if (signalNotes.isEmpty)
        'Lần gần nhất: $lastLabel · Tuần ${weeklyLogs.length} lần · Tháng ${monthlyLogs.length} lần.',
      if (preferredChargeType == ChargeType.ac)
        'Tỉ lệ sạc nhanh DC đang cao ($weeklyDcCount lần/7 ngày) — nên xen kẽ sạc AC.',
      if (recommendedMinPercent == 25)
        'Nên cắm sạc sớm khi pin còn ≥25% để hạn chế xả sâu.',
    ].take(3).toList();

    final headline = switch (status) {
      BatteryAdviceStatus.caution => 'Nên giảm trần còn $target% để dưỡng pin',
      BatteryAdviceStatus.optimal => 'Ngưỡng tối ưu hôm nay: $target%',
      BatteryAdviceStatus.balanceNeeded => 'Nên sạc 100% cân bằng cell',
    };

    final summary = preferredChargeType == ChargeType.ac
        ? 'Giữ pin trong khoảng $recommendedMinPercent%–$target%, ưu tiên sạc chậm AC.'
        : 'Sạc trong khoảng $recommendedMinPercent%–$target% phù hợp nhịp chạy hiện tại.';

    return BatteryChargeAdvice(
      recommendedTargetPercent: target,
      recommendedMinPercent: recommendedMinPercent,
      preferredChargeType: preferredChargeType,
      status: status,
      headline: headline,
      summary: summary,
      reasons: reasons,
      weeklyChargeCount: weeklyLogs.length,
      monthlyChargeCount: monthlyLogs.length,
      weeklyDcCount: weeklyDcCount,
      monthlyDcRatio: monthlyDcRatio,
      daysSinceLastFull: daysSinceLastFull,
      sessionsSinceLastFull: sessionsSinceLastFull,
      lastSession: lastSession,
      careScore: careScore,
    );
  }

  int _computeCareScore({
    required int weeklyHighCharges,
    required int? daysSinceLastFull,
    required int severeDeepDischargeMonth,
    required int monthlyCount,
    required double monthlyDcRatio,
  }) {
    var score = 100;
    score -= math.max(0, weeklyHighCharges - 1) * 8;
    if (daysSinceLastFull != null && daysSinceLastFull > 14) {
      score -= 10;
    }
    score -= severeDeepDischargeMonth * 8;
    if (monthlyCount >= 4 && monthlyDcRatio >= 0.70) {
      score -= ((monthlyDcRatio - 0.50) * 30).round();
    }
    return score.clamp(40, 100);
  }

  int _compareLogsDesc(ChargingLog a, ChargingLog b) {
    final dateCmp = _dateOnly(b.date).compareTo(_dateOnly(a.date));
    if (dateCmp != 0) return dateCmp;
    final aTime = a.createdAt;
    final bTime = b.createdAt;
    if (aTime != null && bTime != null) {
      return bTime.compareTo(aTime);
    }
    if (bTime != null) return 1;
    if (aTime != null) return -1;
    return 0;
  }

  DateTime _dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  String _formatSessionLabel(ChargingLog log) {
    final type = log.chargeType == ChargeType.ac ? 'AC' : 'DC';
    return '${log.startPercent}%→${log.endPercent}% ($type)';
  }
}
