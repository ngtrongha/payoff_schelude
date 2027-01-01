import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/default_seed_constants.dart';
import '../../../../core/models/models.dart';
import '../../../../core/services/app_update_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_update_dialog.dart';
import '../../../../core/widgets/hairline_card.dart';
import '../../../auth/bloc/auth_bloc.dart';
import '../../../auth/bloc/auth_event.dart';
import '../../bloc/loan_config_bloc.dart';
import '../../bloc/loan_config_event.dart';

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key, required this.bundle});

  final PayoffDataBundle bundle;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final loan = bundle.loanConfig;
    final rates = [...bundle.interestRates]
      ..sort((a, b) => a.effectiveMonth.compareTo(b.effectiveMonth));
    final cards = bundle.cardInstallments;
    final themeMode = context.watch<ThemeCubit>().state;
    final userEmail = context.watch<AuthBloc>().state.user?.email ?? '';

    final feeSummary = loan.prepaymentFeeRules
        .map((r) => AppFormatters.formatPercent(r.feePercent, decimals: 0))
        .join(' · ');

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        HairlineCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Khoản vay & Quỹ ban đầu',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  IconButton(
                    key: const Key('edit_loan_config_button'),
                    onPressed: () => _showEditLoanDialog(context, loan),
                    icon: Icon(
                      LucideIcons.pencil,
                      size: 16,
                      color: palette.textSecondary,
                    ),
                    tooltip: 'Chỉnh sửa khoản vay',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _ConfigRow(
                label: 'Tên xe',
                value: loan.vehicleName,
                isMono: false,
              ),
              _ConfigRow(
                label: 'Khoản nợ gốc',
                value: AppFormatters.formatVnd(loan.principal),
              ),
              _ConfigRow(
                label: 'Thời gian vay',
                value: '${loan.termMonths} tháng',
              ),
              _ConfigRow(
                label: 'Quỹ để dành ban đầu',
                value: AppFormatters.formatVnd(loan.initialSavings),
                valueColor: palette.accent,
              ),
              _ConfigRow(
                label: 'Thu ròng dự kiến/tháng',
                value: AppFormatters.formatVnd(loan.expectedMonthlyNetIncome),
              ),
              _ConfigRow(
                label: 'Phí tất toán trước hạn',
                value: feeSummary.isEmpty ? '0%' : feeSummary,
                showDivider: false,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        HairlineCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Mốc lãi suất thả nổi',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  TextButton.icon(
                    key: const Key('add_rate_milestone_button'),
                    onPressed: () => _showInterestRateDialog(
                      context,
                      loanConfigId: loan.id,
                      userId: loan.userId,
                    ),
                    icon: Icon(LucideIcons.plus, size: 15, color: palette.accent),
                    label: Text(
                      'Thêm mốc',
                      style: TextStyle(color: palette.accent, fontSize: 13),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              for (final rate in rates) ...[
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: palette.raised,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: palette.hairline),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 2,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  'Từ tháng ${rate.effectiveMonth}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  AppFormatters.formatPercent(
                                    rate.annualRate,
                                    suffix: '%/năm',
                                  ),
                                  style: AppTypography.mono(
                                    context,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: palette.accent,
                                  ),
                                ),
                              ],
                            ),
                            if (rate.note.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                rate.note,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => _showInterestRateDialog(
                          context,
                          loanConfigId: loan.id,
                          userId: loan.userId,
                          existing: rate,
                        ),
                        icon: Icon(
                          LucideIcons.pencil,
                          size: 16,
                          color: palette.textSecondary,
                        ),
                        tooltip: 'Sửa mốc lãi suất',
                      ),
                      if (rates.length > 1)
                        IconButton(
                          onPressed: () => context.read<LoanConfigBloc>().add(
                            LoanConfigEvent.deleteInterestRate(rate.id),
                          ),
                          icon: Icon(
                            LucideIcons.trash2,
                            size: 16,
                            color: palette.textMuted,
                          ),
                          tooltip: 'Xóa mốc lãi suất',
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        HairlineCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Thẻ trả góp & Chi phí xe',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  TextButton.icon(
                    key: const Key('add_card_installment_button'),
                    onPressed: () => _showCardDialog(
                      context,
                      userId: loan.userId,
                      defaultStartDate: loan.startDate,
                    ),
                    icon: Icon(LucideIcons.plus, size: 15, color: palette.accent),
                    label: Text(
                      'Thêm thẻ',
                      style: TextStyle(color: palette.accent, fontSize: 13),
                    ),
                  ),
                  IconButton(
                    onPressed: () => _showOperatingCostDialog(context, loan),
                    icon: Icon(
                      LucideIcons.pencil,
                      size: 16,
                      color: palette.textSecondary,
                    ),
                    tooltip: 'Sửa chi phí vận hành',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (cards.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    'Chưa có thẻ trả góp',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                )
              else
                for (final card in cards)
                  Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: palette.raised,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: palette.hairline),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                card.cardName,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${AppFormatters.formatVnd(card.totalAmount)} / ${card.termMonths}T · Phí ${AppFormatters.formatPercent(card.conversionFee, decimals: 2)}',
                                style: AppTypography.mono(
                                  context,
                                  fontSize: 12,
                                  color: palette.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => _showCardDialog(
                            context,
                            userId: loan.userId,
                            defaultStartDate: loan.startDate,
                            existing: card,
                          ),
                          icon: Icon(
                            LucideIcons.pencil,
                            size: 16,
                            color: palette.textSecondary,
                          ),
                          tooltip: 'Sửa thẻ',
                        ),
                        IconButton(
                          onPressed: () => context.read<LoanConfigBloc>().add(
                            LoanConfigEvent.deleteCardInstallment(card.id),
                          ),
                          icon: Icon(
                            LucideIcons.trash2,
                            size: 16,
                            color: palette.textMuted,
                          ),
                          tooltip: 'Xóa thẻ',
                        ),
                      ],
                    ),
                  ),
              _ConfigRow(
                label: 'Nuôi xe cố định',
                value:
                    '${AppFormatters.formatVnd(loan.monthlyMaintenance)}/tháng\n(${AppFormatters.formatVnd(loan.monthlyMaintenance * 12)}/năm)',
              ),
              _ConfigRow(
                label: 'BH thân vỏ (từ T${loan.bodyInsuranceStartMonth})',
                value:
                    '${AppFormatters.formatVnd(loan.bodyInsuranceMonthly)}/tháng\n(${AppFormatters.formatVnd(loan.bodyInsuranceMonthly * 12)}/năm)',
              ),
              _ConfigRow(
                label: 'Thuế doanh thu',
                value: AppFormatters.formatPercent(loan.taxRate),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Chi phí cố định khác (Tháng / Năm)',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: palette.textPrimary,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    key: const Key('add_recurring_cost_button'),
                    onPressed: () => _showRecurringCostDialog(context, loan),
                    icon: Icon(LucideIcons.plus, size: 15, color: palette.accent),
                    label: Text(
                      'Thêm chi phí',
                      style: TextStyle(color: palette.accent, fontSize: 13),
                    ),
                  ),
                ],
              ),
              if (loan.recurringCosts.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    'Chưa có chi phí khác (ví dụ: Đăng kiểm, Phí đường bộ, BH TNDS).',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                )
              else
                for (final cost in loan.recurringCosts)
                  Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: palette.raised,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: palette.hairline),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 6,
                                runSpacing: 2,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    cost.name,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: palette.card,
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(color: palette.hairline),
                                    ),
                                    child: Text(
                                      cost.frequency == CostFrequency.yearly
                                          ? 'Hàng năm'
                                          : 'Hàng tháng',
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: palette.textSecondary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                cost.frequency == CostFrequency.yearly
                                    ? '${AppFormatters.formatVnd(cost.amount)}/năm (~${AppFormatters.formatVnd(cost.monthlyEquivalent)}/T) · từ T${cost.startMonth}'
                                    : '${AppFormatters.formatVnd(cost.amount)}/tháng · từ T${cost.startMonth}',
                                style: AppTypography.mono(
                                  context,
                                  fontSize: 11,
                                  color: palette.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => _showRecurringCostDialog(
                            context,
                            loan,
                            existing: cost,
                          ),
                          icon: Icon(
                            LucideIcons.pencil,
                            size: 16,
                            color: palette.textSecondary,
                          ),
                          tooltip: 'Sửa chi phí',
                        ),
                        IconButton(
                          onPressed: () {
                            final next = loan.recurringCosts
                                .where((e) => e.id != cost.id)
                                .toList();
                            context.read<LoanConfigBloc>().add(
                              LoanConfigEvent.updateLoanConfig(
                                loan.copyWith(recurringCosts: next),
                              ),
                            );
                          },
                          icon: Icon(
                            LucideIcons.trash2,
                            size: 16,
                            color: palette.textMuted,
                          ),
                          tooltip: 'Xóa chi phí',
                        ),
                      ],
                    ),
                  ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        HairlineCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Giao diện & Tài khoản',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Chế độ hiển thị',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: palette.raised,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: palette.hairline),
                    ),
                    child: Row(
                      children: [
                        _ThemeToggleChip(
                          label: 'Tối',
                          selected: themeMode == ThemeMode.dark,
                          onTap: () => context.read<ThemeCubit>().setThemeMode(
                            ThemeMode.dark,
                          ),
                        ),
                        _ThemeToggleChip(
                          label: 'Sáng',
                          selected: themeMode == ThemeMode.light,
                          onTap: () => context.read<ThemeCubit>().setThemeMode(
                            ThemeMode.light,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Divider(color: palette.hairline),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tài khoản Supabase',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        if (userEmail.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            userEmail,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: palette.accent,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Đang đồng bộ',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: palette.accent,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Divider(color: palette.hairline),
              const SizedBox(height: 12),
              const _AppUpdateRow(),
              const SizedBox(height: 14),
              SizedBox(
                height: 44,
                child: OutlinedButton.icon(
                  key: const Key('settings_sign_out_button'),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: palette.raised,
                    foregroundColor: palette.negative,
                    side: BorderSide(color: palette.hairline),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () => context.read<AuthBloc>().add(
                    const AuthEvent.signOutRequested(),
                  ),
                  icon: const Icon(LucideIcons.logOut, size: 16),
                  label: const Text('Đăng xuất'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _showEditLoanDialog(
    BuildContext context,
    LoanConfig loan,
  ) async {
    final nameCtrl = TextEditingController(text: loan.vehicleName);
    final principalCtrl = TextEditingController(
      text: loan.principal.round().toString(),
    );
    final termCtrl = TextEditingController(text: loan.termMonths.toString());
    final initialSavCtrl = TextEditingController(
      text: loan.initialSavings.round().toString(),
    );
    final expectedIncomeCtrl = TextEditingController(
      text: loan.expectedMonthlyNetIncome.round().toString(),
    );
    final savRateCtrl = TextEditingController(
      text: loan.savingsInterestRate.toString(),
    );

    double feeAt(int idx) => idx < loan.prepaymentFeeRules.length
        ? loan.prepaymentFeeRules[idx].feePercent
        : 0.0;

    final fee1Ctrl = TextEditingController(text: feeAt(0).toString());
    final fee2Ctrl = TextEditingController(text: feeAt(1).toString());
    final fee3Ctrl = TextEditingController(text: feeAt(2).toString());
    final fee4Ctrl = TextEditingController(text: feeAt(3).toString());

    final bloc = context.read<LoanConfigBloc>();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cấu hình Khoản vay'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Tên xe / Khoản vay'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: principalCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Khoản nợ gốc (VNĐ)',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: termCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Thời gian vay (tháng)',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: initialSavCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Quỹ để dành ban đầu (VNĐ)',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: expectedIncomeCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Thu ròng dự kiến/tháng (VNĐ)',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: savRateCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Lãi suất tiết kiệm Quỹ (%/năm)',
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: fee1Ctrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(labelText: 'Phí N1 (%)'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: fee2Ctrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(labelText: 'Phí N2 (%)'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: fee3Ctrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(labelText: 'Phí N3 (%)'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: fee4Ctrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Phí N4+ (%)',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () {
              final principal =
                  double.tryParse(principalCtrl.text) ?? loan.principal;
              final term = int.tryParse(termCtrl.text) ?? loan.termMonths;
              final initSav =
                  double.tryParse(initialSavCtrl.text) ?? loan.initialSavings;
              final expInc =
                  double.tryParse(expectedIncomeCtrl.text) ??
                  loan.expectedMonthlyNetIncome;
              final savRate =
                  double.tryParse(savRateCtrl.text.replaceAll(',', '.')) ??
                  loan.savingsInterestRate;

              if (principal <= 0 || term <= 0) return;

              double parseFee(TextEditingController c, double fallback) =>
                  double.tryParse(c.text.replaceAll(',', '.')) ?? fallback;

              final rules = <PrepaymentFeeRule>[
                PrepaymentFeeRule(
                  fromMonth: 1,
                  toMonth: 12,
                  feePercent: parseFee(fee1Ctrl, 0.0),
                ),
                if (term > 12)
                  PrepaymentFeeRule(
                    fromMonth: 13,
                    toMonth: 24,
                    feePercent: parseFee(fee2Ctrl, 0.0),
                  ),
                if (term > 24)
                  PrepaymentFeeRule(
                    fromMonth: 25,
                    toMonth: 36,
                    feePercent: parseFee(fee3Ctrl, 0.0),
                  ),
                if (term > 36)
                  PrepaymentFeeRule(
                    fromMonth: 37,
                    toMonth: term,
                    feePercent: parseFee(fee4Ctrl, 0.0),
                  ),
              ];

              bloc.add(
                LoanConfigEvent.updateLoanConfig(
                  loan.copyWith(
                    vehicleName: nameCtrl.text.trim().isEmpty
                        ? loan.vehicleName
                        : nameCtrl.text.trim(),
                    principal: principal,
                    termMonths: term,
                    initialSavings: initSav,
                    expectedMonthlyNetIncome: expInc,
                    savingsInterestRate: savRate,
                    prepaymentFeeRules: rules,
                  ),
                ),
              );
              Navigator.of(ctx).pop();
            },
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
  }

  Future<void> _showInterestRateDialog(
    BuildContext context, {
    required String loanConfigId,
    required String userId,
    InterestRateSchedule? existing,
  }) async {
    final monthCtrl = TextEditingController(
      text: (existing?.effectiveMonth ?? 13).toString(),
    );
    final rateCtrl = TextEditingController(
      text: (existing?.annualRate ?? 0.0).toString(),
    );
    final noteCtrl = TextEditingController(text: existing?.note ?? '');
    final bloc = context.read<LoanConfigBloc>();

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          existing == null
              ? 'Thêm mốc lãi suất thả nổi'
              : 'Cập nhật mốc lãi suất',
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: monthCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Tháng bắt đầu áp dụng (>= 1)',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: rateCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Lãi suất năm (%/năm)',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: noteCtrl,
              decoration: const InputDecoration(labelText: 'Ghi chú kỳ điều chỉnh'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () {
              final month = int.tryParse(monthCtrl.text) ?? 1;
              final rate =
                  double.tryParse(rateCtrl.text.replaceAll(',', '.')) ?? 0.0;
              if (month < 1 || rate < 0) return;

              bloc.add(
                LoanConfigEvent.saveInterestRate(
                  InterestRateSchedule(
                    id: existing?.id ?? const Uuid().v4(),
                    loanConfigId: loanConfigId,
                    userId: userId,
                    effectiveMonth: month,
                    effectiveDate: existing?.effectiveDate,
                    annualRate: rate,
                    note: noteCtrl.text.trim(),
                  ),
                ),
              );
              Navigator.of(ctx).pop();
            },
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
  }

  Future<void> _showCardDialog(
    BuildContext context, {
    required String userId,
    required DateTime defaultStartDate,
    CardInstallment? existing,
  }) async {
    final nameCtrl = TextEditingController(text: existing?.cardName ?? '');
    final amountCtrl = TextEditingController(
      text: existing == null ? '' : existing.totalAmount.round().toString(),
    );
    final termCtrl = TextEditingController(
      text: (existing?.termMonths ?? 12).toString(),
    );
    final feeCtrl = TextEditingController(
      text: (existing?.conversionFee ?? 0.0).toString(),
    );
    final bloc = context.read<LoanConfigBloc>();

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          existing == null
              ? 'Thêm thẻ trả góp'
              : 'Cập nhật thẻ ${existing.cardName}',
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Tên thẻ'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Tổng tiền góp (VNĐ)',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: termCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(labelText: 'Số tháng góp'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: feeCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Phí chuyển đổi tháng 1 (%)',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () {
              final name = nameCtrl.text.trim();
              final amt = double.tryParse(amountCtrl.text) ?? 0.0;
              final term = int.tryParse(termCtrl.text) ?? 0;
              final fee =
                  double.tryParse(feeCtrl.text.replaceAll(',', '.')) ?? 0.0;
              if (name.isEmpty || amt <= 0 || term <= 0) return;

              bloc.add(
                LoanConfigEvent.saveCardInstallment(
                  CardInstallment(
                    id: existing?.id ?? const Uuid().v4(),
                    userId: userId,
                    cardName: name,
                    totalAmount: amt,
                    termMonths: term,
                    conversionFee: fee,
                    startDate: existing?.startDate ?? defaultStartDate,
                  ),
                ),
              );
              Navigator.of(ctx).pop();
            },
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
  }

  Future<void> _showOperatingCostDialog(
    BuildContext context,
    LoanConfig loan,
  ) async {
    final maintCtrl = TextEditingController(
      text: loan.monthlyMaintenance.round().toString(),
    );
    final insCtrl = TextEditingController(
      text: loan.bodyInsuranceMonthly.round().toString(),
    );
    final insMonthCtrl = TextEditingController(
      text: loan.bodyInsuranceStartMonth.toString(),
    );
    final taxCtrl = TextEditingController(text: loan.taxRate.toString());
    var maintFreq = CostFrequency.monthly;
    var insFreq = CostFrequency.monthly;
    final bloc = context.read<LoanConfigBloc>();

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final palette = ctx.palette;
          final maintRaw = double.tryParse(maintCtrl.text) ?? 0.0;
          final insRaw = double.tryParse(insCtrl.text) ?? 0.0;

          return AlertDialog(
            title: const Text('Chi phí vận hành & Thuế'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Nuôi xe cố định',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                      _FrequencyToggle(
                        value: maintFreq,
                        onChanged: (next) {
                          if (next == maintFreq) return;
                          final currentVal =
                              double.tryParse(maintCtrl.text) ?? 0.0;
                          final converted = next == CostFrequency.yearly
                              ? currentVal * 12
                              : currentVal / 12;
                          maintCtrl.text = converted <= 0
                              ? ''
                              : converted.round().toString();
                          setDialogState(() => maintFreq = next);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: maintCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: maintFreq == CostFrequency.yearly
                          ? 'Nuôi xe hàng năm (VNĐ)'
                          : 'Nuôi xe hàng tháng (VNĐ)',
                    ),
                    onChanged: (_) => setDialogState(() {}),
                  ),
                  if (maintFreq == CostFrequency.yearly && maintRaw > 0) ...[
                    const SizedBox(height: 4),
                    Text(
                      '= ${AppFormatters.formatVnd(maintRaw / 12)}/tháng',
                      style: AppTypography.mono(
                        ctx,
                        fontSize: 11,
                        color: palette.accent,
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Bảo hiểm thân vỏ',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                      _FrequencyToggle(
                        value: insFreq,
                        onChanged: (next) {
                          if (next == insFreq) return;
                          final currentVal =
                              double.tryParse(insCtrl.text) ?? 0.0;
                          final converted = next == CostFrequency.yearly
                              ? currentVal * 12
                              : currentVal / 12;
                          insCtrl.text = converted <= 0
                              ? ''
                              : converted.round().toString();
                          setDialogState(() => insFreq = next);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: insCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: insFreq == CostFrequency.yearly
                          ? 'BH thân vỏ/năm (VNĐ)'
                          : 'BH thân vỏ/tháng (VNĐ)',
                    ),
                    onChanged: (_) => setDialogState(() {}),
                  ),
                  if (insFreq == CostFrequency.yearly && insRaw > 0) ...[
                    const SizedBox(height: 4),
                    Text(
                      '= ${AppFormatters.formatVnd(insRaw / 12)}/tháng',
                      style: AppTypography.mono(
                        ctx,
                        fontSize: 11,
                        color: palette.accent,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  TextField(
                    controller: insMonthCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      labelText: 'Áp dụng BH từ tháng',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: taxCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Thuế doanh thu (%)',
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('Hủy'),
              ),
              FilledButton(
                onPressed: () {
                  final rawMaint = double.tryParse(maintCtrl.text);
                  final maint = rawMaint == null
                      ? loan.monthlyMaintenance
                      : (maintFreq == CostFrequency.yearly
                            ? rawMaint / 12.0
                            : rawMaint);
                  final rawIns = double.tryParse(insCtrl.text);
                  final ins = rawIns == null
                      ? loan.bodyInsuranceMonthly
                      : (insFreq == CostFrequency.yearly
                            ? rawIns / 12.0
                            : rawIns);
                  final insM =
                      int.tryParse(insMonthCtrl.text) ??
                      loan.bodyInsuranceStartMonth;
                  final tax =
                      double.tryParse(taxCtrl.text.replaceAll(',', '.')) ??
                      loan.taxRate;

                  bloc.add(
                    LoanConfigEvent.updateLoanConfig(
                      loan.copyWith(
                        monthlyMaintenance: maint,
                        bodyInsuranceMonthly: ins,
                        bodyInsuranceStartMonth: insM < 1 ? 1 : insM,
                        taxRate: tax,
                      ),
                    ),
                  );
                  Navigator.of(ctx).pop();
                },
                child: const Text('Lưu'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showRecurringCostDialog(
    BuildContext context,
    LoanConfig loan, {
    RecurringCostItem? existing,
  }) async {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final amountCtrl = TextEditingController(
      text: existing == null ? '' : existing.amount.round().toString(),
    );
    final startMonthCtrl = TextEditingController(
      text: (existing?.startMonth ?? 1).toString(),
    );
    var frequency = existing?.frequency ?? CostFrequency.yearly;
    final bloc = context.read<LoanConfigBloc>();

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final palette = ctx.palette;
          final rawAmt = double.tryParse(amountCtrl.text) ?? 0.0;

          return AlertDialog(
            title: Text(
              existing == null ? 'Thêm chi phí cố định' : 'Sửa chi phí cố định',
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (existing == null) ...[
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        for (final preset
                            in DefaultSeedConstants.recurringCostPresets)
                          ActionChip(
                            label: Text(
                              preset.name,
                              style: const TextStyle(fontSize: 11),
                            ),
                            onPressed: () {
                              nameCtrl.text = preset.name;
                              amountCtrl.text = preset.amount
                                  .round()
                                  .toString();
                              setDialogState(() {
                                frequency = preset.isYearly
                                    ? CostFrequency.yearly
                                    : CostFrequency.monthly;
                              });
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                  TextField(
                    key: const Key('recurring_cost_name_field'),
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Tên chi phí',
                      hintText: 'Ví dụ: Đăng kiểm, Phí đường bộ',
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Chu kỳ thanh toán',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                      _FrequencyToggle(
                        value: frequency,
                        onChanged: (next) =>
                            setDialogState(() => frequency = next),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    key: const Key('recurring_cost_amount_field'),
                    controller: amountCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: frequency == CostFrequency.yearly
                          ? 'Số tiền / năm (VNĐ)'
                          : 'Số tiền / tháng (VNĐ)',
                    ),
                    onChanged: (_) => setDialogState(() {}),
                  ),
                  if (frequency == CostFrequency.yearly && rawAmt > 0) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Quy đổi: ${AppFormatters.formatVnd(rawAmt / 12)}/tháng',
                      style: AppTypography.mono(
                        ctx,
                        fontSize: 11,
                        color: palette.accent,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  TextField(
                    controller: startMonthCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      labelText: 'Áp dụng từ tháng thứ (>= 1)',
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('Hủy'),
              ),
              FilledButton(
                key: const Key('save_recurring_cost_button'),
                onPressed: () {
                  final name = nameCtrl.text.trim();
                  final amt = double.tryParse(amountCtrl.text) ?? 0.0;
                  final startM = (int.tryParse(startMonthCtrl.text) ?? 1)
                      .clamp(1, loan.termMonths);
                  if (name.isEmpty || amt <= 0) return;

                  final item = RecurringCostItem(
                    id: existing?.id ?? const Uuid().v4(),
                    name: name,
                    amount: amt,
                    frequency: frequency,
                    startMonth: startM,
                  );

                  final nextList = [...loan.recurringCosts];
                  final idx = nextList.indexWhere((e) => e.id == item.id);
                  if (idx >= 0) {
                    nextList[idx] = item;
                  } else {
                    nextList.add(item);
                  }

                  bloc.add(
                    LoanConfigEvent.updateLoanConfig(
                      loan.copyWith(recurringCosts: nextList),
                    ),
                  );
                  Navigator.of(ctx).pop();
                },
                child: const Text('Lưu'),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AppUpdateRow extends StatefulWidget {
  const _AppUpdateRow();

  @override
  State<_AppUpdateRow> createState() => _AppUpdateRowState();
}

class _AppUpdateRowState extends State<_AppUpdateRow> {
  bool _checking = false;

  Future<void> _onCheck() async {
    if (_checking) return;
    setState(() => _checking = true);
    final service =
        context.read<AppUpdateService?>() ?? AppUpdateService();
    final palette = context.palette;

    try {
      final info = await service.checkForUpdate();
      if (!mounted) return;
      if (info != null && info.hasUpdate) {
        await AppUpdateDialog.show(
          context,
          info: info,
          updateService: service,
          allowSkipVersion: false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Bạn đang dùng phiên bản mới nhất (v${AppUpdateService.currentVersion})',
            ),
          ),
        );
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Không thể kiểm tra cập nhật: $error'),
          backgroundColor: palette.negative,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _checking = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ứng dụng',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 2),
              Text(
                'Phiên bản v${AppUpdateService.currentVersion}',
                style: AppTypography.mono(
                  context,
                  fontSize: 12,
                  color: palette.textMuted,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        OutlinedButton(
          key: const Key('check_update_button'),
          style: OutlinedButton.styleFrom(
            backgroundColor: palette.raised,
            foregroundColor: palette.accent,
            side: BorderSide(color: palette.hairline),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            minimumSize: const Size(0, 38),
          ),
          onPressed: _checking ? null : _onCheck,
          child: _checking
              ? SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: palette.accent,
                  ),
                )
              : const Text(
                  'Kiểm tra cập nhật',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
        ),
      ],
    );
  }
}

class _FrequencyToggle extends StatelessWidget {
  const _FrequencyToggle({required this.value, required this.onChanged});

  final CostFrequency value;
  final ValueChanged<CostFrequency> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: palette.raised,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: palette.hairline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ThemeToggleChip(
            label: 'Tháng',
            selected: value == CostFrequency.monthly,
            onTap: () => onChanged(CostFrequency.monthly),
          ),
          _ThemeToggleChip(
            label: 'Năm',
            selected: value == CostFrequency.yearly,
            onTap: () => onChanged(CostFrequency.yearly),
          ),
        ],
      ),
    );
  }
}

class _ConfigRow extends StatelessWidget {
  const _ConfigRow({
    required this.label,
    required this.value,
    this.isMono = true,
    this.valueColor,
    this.showDivider = true,
  });

  final String label;
  final String value;
  final bool isMono;
  final Color? valueColor;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  value,
                  textAlign: TextAlign.right,
                  style: isMono
                      ? AppTypography.mono(
                          context,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: valueColor ?? palette.textPrimary,
                        )
                      : TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: valueColor ?? palette.textPrimary,
                        ),
                ),
              ),
            ],
          ),
        ),
        if (showDivider) Divider(color: palette.hairline),
      ],
    );
  }
}

class _ThemeToggleChip extends StatelessWidget {
  const _ThemeToggleChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? palette.card : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: selected ? Border.all(color: palette.hairline) : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
            color: selected ? palette.textPrimary : palette.textMuted,
          ),
        ),
      ),
    );
  }
}
