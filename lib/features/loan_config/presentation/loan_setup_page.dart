import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/default_seed_constants.dart';
import '../../../core/models/recurring_cost_item.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/hairline_card.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_event.dart';
import '../bloc/loan_setup_cubit.dart';
import '../bloc/loan_setup_state.dart';

/// 3-step onboarding wizard allowing an authenticated user to create their
/// real loan basis ("Cơ số nợ") from scratch with zero mock/demo values.
class LoanSetupPage extends StatefulWidget {
  const LoanSetupPage({super.key});

  @override
  State<LoanSetupPage> createState() => _LoanSetupPageState();
}

class _LoanSetupPageState extends State<LoanSetupPage> {
  final _vehicleNameCtrl = TextEditingController();
  final _principalCtrl = TextEditingController();
  final _termCtrl = TextEditingController();
  final _initialSavingsCtrl = TextEditingController();
  final _expectedIncomeCtrl = TextEditingController();

  final _savingsRateCtrl = TextEditingController();
  final _feeY1Ctrl = TextEditingController();
  final _feeY2Ctrl = TextEditingController();
  final _feeY3Ctrl = TextEditingController();
  final _feeY4Ctrl = TextEditingController();

  final _taxRateCtrl = TextEditingController();
  final _maintenanceCtrl = TextEditingController();
  final _bodyInsuranceCtrl = TextEditingController();
  final _bodyInsuranceMonthCtrl = TextEditingController(text: '25');

  final _cardNameCtrl = TextEditingController();
  final _cardAmountCtrl = TextEditingController();
  final _cardTermCtrl = TextEditingController(text: '12');
  final _cardFeeCtrl = TextEditingController();

  @override
  void dispose() {
    _vehicleNameCtrl.dispose();
    _principalCtrl.dispose();
    _termCtrl.dispose();
    _initialSavingsCtrl.dispose();
    _expectedIncomeCtrl.dispose();
    _savingsRateCtrl.dispose();
    _feeY1Ctrl.dispose();
    _feeY2Ctrl.dispose();
    _feeY3Ctrl.dispose();
    _feeY4Ctrl.dispose();
    _taxRateCtrl.dispose();
    _maintenanceCtrl.dispose();
    _bodyInsuranceCtrl.dispose();
    _bodyInsuranceMonthCtrl.dispose();
    _cardNameCtrl.dispose();
    _cardAmountCtrl.dispose();
    _cardTermCtrl.dispose();
    _cardFeeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return BlocBuilder<LoanSetupCubit, LoanSetupState>(
      builder: (context, state) {
        final cubit = context.read<LoanSetupCubit>();

        return Scaffold(
          appBar: AppBar(
            backgroundColor: palette.background,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            titleSpacing: 16,
            title: Text(
              'Thiết lập cơ số nợ',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            actions: [
              TextButton.icon(
                onPressed: () => context.read<AuthBloc>().add(
                  const AuthEvent.signOutRequested(),
                ),
                icon: Icon(
                  LucideIcons.logOut,
                  size: 16,
                  color: palette.textSecondary,
                ),
                label: Text(
                  'Đăng xuất',
                  style: TextStyle(color: palette.textSecondary),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: _StepIndicator(
                          stepNumber: 1,
                          title: 'Khoản nợ',
                          active: state.currentStep == 0,
                          done: state.currentStep > 0,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _StepIndicator(
                          stepNumber: 2,
                          title: 'Lãi suất',
                          active: state.currentStep == 1,
                          done: state.currentStep > 1,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _StepIndicator(
                          stepNumber: 3,
                          title: 'Vận hành',
                          active: state.currentStep == 2,
                          done: false,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                    child: switch (state.currentStep) {
                      0 => _buildStep0(context, state, cubit),
                      1 => _buildStep1(context, state, cubit),
                      _ => _buildStep2(context, state, cubit),
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  decoration: BoxDecoration(
                    color: palette.navBar,
                    border: Border(top: BorderSide(color: palette.hairline)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (state.errorMessage != null) ...[
                        Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: palette.negativeSurface,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            state.errorMessage!,
                            style: TextStyle(
                              fontSize: 13,
                              color: palette.negative,
                            ),
                          ),
                        ),
                      ],
                      Row(
                        children: [
                          if (state.currentStep > 0) ...[
                            Expanded(
                              child: SizedBox(
                                height: 48,
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    backgroundColor: palette.raised,
                                    foregroundColor: palette.textPrimary,
                                    side: BorderSide(color: palette.hairline),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  onPressed: state.isSubmitting
                                      ? null
                                      : cubit.previousStep,
                                  child: const Text('Quay lại'),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                          ],
                          Expanded(
                            flex: 2,
                            child: SizedBox(
                              height: 48,
                              child: FilledButton(
                                key: Key(
                                  state.currentStep < 2
                                      ? 'setup_next_button'
                                      : 'setup_submit_button',
                                ),
                                style: FilledButton.styleFrom(
                                  backgroundColor: palette.accent,
                                  foregroundColor: palette.onAccent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed: state.isSubmitting
                                    ? null
                                    : () {
                                        if (state.currentStep < 2) {
                                          cubit.nextStep();
                                        } else {
                                          cubit.submit();
                                        }
                                      },
                                child: state.isSubmitting
                                    ? SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: palette.onAccent,
                                        ),
                                      )
                                    : Text(
                                        state.currentStep < 2
                                            ? 'Tiếp tục'
                                            : 'Tạo khoản nợ & Bắt đầu',
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStep0(
    BuildContext context,
    LoanSetupState state,
    LoanSetupCubit cubit,
  ) {
    final palette = context.palette;
    return HairlineCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Thông tin khoản nợ gốc & Quỹ khởi điểm',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            'Nhập các thông số hợp đồng vay và số tiền thực tế bạn đang có trong Quỹ.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          TextField(
            key: const Key('setup_vehicle_name'),
            controller: _vehicleNameCtrl,
            decoration: const InputDecoration(
              labelText: 'Tên xe / Khoản vay *',
              hintText: 'Ví dụ: VinFast VF 5 Plus',
            ),
            onChanged: cubit.updateVehicleName,
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('setup_principal'),
            controller: _principalCtrl,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: AppTypography.mono(context, fontSize: 15),
            decoration: const InputDecoration(
              labelText: 'Khoản nợ gốc ngân hàng (VNĐ) *',
              hintText: 'Ví dụ: 450000000',
            ),
            onChanged: (v) => cubit.updatePrincipal(double.tryParse(v) ?? 0.0),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  key: const Key('setup_term_months'),
                  controller: _termCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: AppTypography.mono(context, fontSize: 15),
                  decoration: const InputDecoration(
                    labelText: 'Thời gian vay (tháng) *',
                    hintText: 'Ví dụ: 60',
                  ),
                  onChanged: (v) =>
                      cubit.updateTermMonths(int.tryParse(v) ?? 0),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: InkWell(
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: state.startDate,
                      firstDate: DateTime(2018),
                      lastDate: DateTime(2040),
                    );
                    if (picked != null) cubit.updateStartDate(picked);
                  },
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 54),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: palette.raised,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: palette.hairline),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ngày bắt đầu vay',
                          style: TextStyle(
                            fontSize: 11,
                            color: palette.textMuted,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          AppFormatters.formatDate(state.startDate),
                          style: AppTypography.mono(context, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('setup_initial_savings'),
            controller: _initialSavingsCtrl,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: AppTypography.mono(context, fontSize: 15),
            decoration: const InputDecoration(
              labelText: 'Số dư Quỹ để dành ban đầu (VNĐ)',
              hintText: '0 nếu bắt đầu từ đầu',
            ),
            onChanged: (v) =>
                cubit.updateInitialSavings(double.tryParse(v) ?? 0.0),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('setup_expected_income'),
            controller: _expectedIncomeCtrl,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: AppTypography.mono(context, fontSize: 15),
            decoration: const InputDecoration(
              labelText: 'Thu nhập ròng dự kiến/tháng (VNĐ)',
              hintText: 'Dùng dự phóng trước khi có lịch sử giao dịch',
            ),
            onChanged: (v) => cubit.updateExpectedMonthlyNetIncome(
              double.tryParse(v) ?? 0.0,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep1(
    BuildContext context,
    LoanSetupState state,
    LoanSetupCubit cubit,
  ) {
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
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
                      'Mốc lãi suất thả nổi (%/năm)',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: cubit.addRateMilestone,
                    icon: Icon(LucideIcons.plus, size: 15, color: palette.accent),
                    label: Text(
                      'Thêm mốc',
                      style: TextStyle(color: palette.accent, fontSize: 13),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              for (var i = 0; i < state.interestRates.length; i++) ...[
                _RateDraftRow(
                  key: ValueKey('rate_draft_${i}_${state.interestRates.length}'),
                  index: i,
                  draft: state.interestRates[i],
                  canDelete: state.interestRates.length > 1 && i > 0,
                  onChanged: (updated) => cubit.updateRateMilestone(i, updated),
                  onDelete: () => cubit.removeRateMilestone(i),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 4),
              TextField(
                controller: _savingsRateCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                style: AppTypography.mono(context, fontSize: 15),
                decoration: const InputDecoration(
                  labelText: 'Lãi suất gửi tiết kiệm của Quỹ (%/năm)',
                  hintText: 'Ví dụ: 5.0',
                ),
                onChanged: (v) => cubit.updateSavingsInterestRate(
                  double.tryParse(v.replaceAll(',', '.')) ?? 0.0,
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
                'Phí tất toán trước hạn theo năm (%)',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _feeY1Ctrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Năm 1 (%)',
                        hintText: '0',
                      ),
                      onChanged: (v) => cubit.updateFeeYear1(
                        double.tryParse(v.replaceAll(',', '.')) ?? 0.0,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _feeY2Ctrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Năm 2 (%)',
                        hintText: '0',
                      ),
                      onChanged: (v) => cubit.updateFeeYear2(
                        double.tryParse(v.replaceAll(',', '.')) ?? 0.0,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _feeY3Ctrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Năm 3 (%)',
                        hintText: '0',
                      ),
                      onChanged: (v) => cubit.updateFeeYear3(
                        double.tryParse(v.replaceAll(',', '.')) ?? 0.0,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _feeY4Ctrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Năm 4+ (%)',
                        hintText: '0',
                      ),
                      onChanged: (v) => cubit.updateFeeYear4Plus(
                        double.tryParse(v.replaceAll(',', '.')) ?? 0.0,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep2(
    BuildContext context,
    LoanSetupState state,
    LoanSetupCubit cubit,
  ) {
    final palette = context.palette;
    final monthlyPrincipal = state.termMonths > 0
        ? state.principal / state.termMonths
        : 0.0;
    final firstRate = state.interestRates.isNotEmpty
        ? state.interestRates.first.annualRate
        : 0.0;
    final firstMonthInterest = state.principal * (firstRate / 100.0 / 12.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HairlineCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Chi phí vận hành & Thuế',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _taxRateCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Thuế doanh thu (%)',
                  hintText: '0 nếu không chạy dịch vụ',
                ),
                onChanged: (v) => cubit.updateTaxRate(
                  double.tryParse(v.replaceAll(',', '.')) ?? 0.0,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Chi phí nuôi xe cố định',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  _SetupFrequencyToggle(
                    value: state.maintenanceFrequency,
                    onChanged: cubit.updateMaintenanceFrequency,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _maintenanceCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: state.maintenanceFrequency == CostFrequency.yearly
                      ? 'Nuôi xe cố định/năm (VNĐ)'
                      : 'Nuôi xe cố định/tháng (VNĐ)',
                  hintText: '0 nếu không có',
                ),
                onChanged: (v) => cubit.updateMonthlyMaintenance(
                  double.tryParse(v) ?? 0.0,
                ),
              ),
              if (state.maintenanceFrequency == CostFrequency.yearly &&
                  state.monthlyMaintenance > 0) ...[
                const SizedBox(height: 4),
                Text(
                  '= ${AppFormatters.formatVnd(state.monthlyMaintenance / 12)}/tháng',
                  style: AppTypography.mono(
                    context,
                    fontSize: 11,
                    color: palette.accent,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Bảo hiểm thân vỏ',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  _SetupFrequencyToggle(
                    value: state.bodyInsuranceFrequency,
                    onChanged: cubit.updateBodyInsuranceFrequency,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _bodyInsuranceCtrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        labelText:
                            state.bodyInsuranceFrequency == CostFrequency.yearly
                                ? 'BH thân vỏ/năm (VNĐ)'
                                : 'BH thân vỏ/tháng (VNĐ)',
                        hintText: '0',
                      ),
                      onChanged: (v) => cubit.updateBodyInsuranceMonthly(
                        double.tryParse(v) ?? 0.0,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _bodyInsuranceMonthCtrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(
                        labelText: 'Từ tháng',
                      ),
                      onChanged: (v) => cubit.updateBodyInsuranceStartMonth(
                        int.tryParse(v) ?? 25,
                      ),
                    ),
                  ),
                ],
              ),
              if (state.bodyInsuranceFrequency == CostFrequency.yearly &&
                  state.bodyInsuranceMonthly > 0) ...[
                const SizedBox(height: 4),
                Text(
                  '= ${AppFormatters.formatVnd(state.bodyInsuranceMonthly / 12)}/tháng',
                  style: AppTypography.mono(
                    context,
                    fontSize: 11,
                    color: palette.accent,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Chi phí định kỳ khác (Đăng kiểm, Phí đường bộ...)',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => _showAddRecurringCostDialog(context, cubit),
                    icon: Icon(LucideIcons.plus, size: 14, color: palette.accent),
                    label: Text(
                      'Thêm',
                      style: TextStyle(fontSize: 12, color: palette.accent),
                    ),
                  ),
                ],
              ),
              for (final cost in state.recurringCosts)
                Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: palette.raised,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: palette.hairline),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          cost.frequency == CostFrequency.yearly
                              ? '${cost.name} · ${AppFormatters.formatVnd(cost.amount)}/năm (~${AppFormatters.formatVnd(cost.monthlyEquivalent)}/T)'
                              : '${cost.name} · ${AppFormatters.formatVnd(cost.amount)}/T',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      IconButton(
                        onPressed: () => cubit.removeRecurringCost(cost.id),
                        icon: Icon(
                          LucideIcons.trash2,
                          size: 14,
                          color: palette.textMuted,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                        padding: EdgeInsets.zero,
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
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Có khoản trả góp thẻ tín dụng?',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  Switch(
                    value: state.hasCardInstallment,
                    activeThumbColor: palette.accent,
                    onChanged: cubit.toggleCardInstallment,
                  ),
                ],
              ),
              if (state.hasCardInstallment) ...[
                const SizedBox(height: 8),
                TextField(
                  controller: _cardNameCtrl,
                  decoration: const InputDecoration(labelText: 'Tên thẻ *'),
                  onChanged: cubit.updateCardName,
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _cardAmountCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Tổng tiền trả góp (VNĐ) *',
                  ),
                  onChanged: (v) => cubit.updateCardTotalAmount(
                    double.tryParse(v) ?? 0.0,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _cardTermCtrl,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Số tháng góp *',
                        ),
                        onChanged: (v) => cubit.updateCardTermMonths(
                          int.tryParse(v) ?? 0,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _cardFeeCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Phí CĐ T1 (%)',
                          hintText: '0',
                        ),
                        onChanged: (v) => cubit.updateCardConversionFee(
                          double.tryParse(v.replaceAll(',', '.')) ?? 0.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        HairlineCard(
          backgroundColor: palette.raised,
          leftAccentColor: palette.accent,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Tóm tắt cơ số nợ khởi tạo',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              _SummaryLine(
                label: 'Gốc đều hàng tháng',
                value: AppFormatters.formatVnd(monthlyPrincipal),
              ),
              const SizedBox(height: 6),
              _SummaryLine(
                label: 'Lãi dự kiến tháng đầu',
                value: AppFormatters.formatVnd(firstMonthInterest),
              ),
              const SizedBox(height: 6),
              _SummaryLine(
                label: 'Quỹ để dành ban đầu',
                value: AppFormatters.formatVnd(state.initialSavings),
                valueColor: palette.accent,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({
    required this.stepNumber,
    required this.title,
    required this.active,
    required this.done,
  });

  final int stepNumber;
  final String title;
  final bool active;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final color = active || done ? palette.accent : palette.textMuted;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: active ? palette.accent.withValues(alpha: 0.12) : palette.card,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: active ? palette.accent : palette.hairline,
        ),
      ),
      child: Text(
        '$stepNumber. $title',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 12,
          fontWeight: active ? FontWeight.w600 : FontWeight.w400,
          color: color,
        ),
      ),
    );
  }
}

class _RateDraftRow extends StatefulWidget {
  const _RateDraftRow({
    super.key,
    required this.index,
    required this.draft,
    required this.canDelete,
    required this.onChanged,
    required this.onDelete,
  });

  final int index;
  final RateMilestoneDraft draft;
  final bool canDelete;
  final ValueChanged<RateMilestoneDraft> onChanged;
  final VoidCallback onDelete;

  @override
  State<_RateDraftRow> createState() => _RateDraftRowState();
}

class _RateDraftRowState extends State<_RateDraftRow> {
  late final TextEditingController _monthCtrl;
  late final TextEditingController _rateCtrl;
  late final TextEditingController _noteCtrl;

  @override
  void initState() {
    super.initState();
    _monthCtrl = TextEditingController(
      text: widget.draft.effectiveMonth.toString(),
    );
    _rateCtrl = TextEditingController(
      text: widget.draft.annualRate == 0
          ? ''
          : widget.draft.annualRate.toString(),
    );
    _noteCtrl = TextEditingController(text: widget.draft.note);
  }

  @override
  void dispose() {
    _monthCtrl.dispose();
    _rateCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  void _emit() {
    widget.onChanged(
      RateMilestoneDraft(
        effectiveMonth: int.tryParse(_monthCtrl.text) ?? 1,
        annualRate:
            double.tryParse(_rateCtrl.text.replaceAll(',', '.')) ?? 0.0,
        note: _noteCtrl.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: palette.raised,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: palette.hairline),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  key: Key('setup_rate_month_${widget.index}'),
                  controller: _monthCtrl,
                  readOnly: widget.index == 0,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(labelText: 'Từ tháng'),
                  onChanged: (_) => _emit(),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  key: Key('setup_rate_value_${widget.index}'),
                  controller: _rateCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Lãi (%/năm) *',
                    hintText: 'Ví dụ: 10.5',
                  ),
                  onChanged: (_) => _emit(),
                ),
              ),
              if (widget.canDelete) ...[
                const SizedBox(width: 4),
                IconButton(
                  onPressed: widget.onDelete,
                  icon: Icon(
                    LucideIcons.trash2,
                    size: 16,
                    color: palette.textMuted,
                  ),
                  tooltip: 'Xóa mốc',
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _noteCtrl,
            decoration: const InputDecoration(
              labelText: 'Ghi chú kỳ lãi suất',
              hintText: 'Ví dụ: Ưu đãi năm đầu',
            ),
            onChanged: (_) => _emit(),
          ),
        ],
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: AppTypography.mono(
            context,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: valueColor ?? palette.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _SetupFrequencyToggle extends StatelessWidget {
  const _SetupFrequencyToggle({required this.value, required this.onChanged});

  final CostFrequency value;
  final ValueChanged<CostFrequency> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    Widget chip(String label, CostFrequency freq) {
      final selected = value == freq;
      return InkWell(
        onTap: () => onChanged(freq),
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: selected ? palette.card : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
            border: selected ? Border.all(color: palette.hairline) : null,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
              color: selected ? palette.textPrimary : palette.textMuted,
            ),
          ),
        ),
      );
    }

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
          chip('Tháng', CostFrequency.monthly),
          chip('Năm', CostFrequency.yearly),
        ],
      ),
    );
  }
}

extension _LoanSetupRecurringDialog on _LoanSetupPageState {
  Future<void> _showAddRecurringCostDialog(
    BuildContext context,
    LoanSetupCubit cubit,
  ) async {
    final nameCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    final startMonthCtrl = TextEditingController(text: '1');
    var frequency = CostFrequency.yearly;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Thêm chi phí định kỳ'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                          amountCtrl.text = preset.amount.round().toString();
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
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Tên chi phí',
                    hintText: 'Ví dụ: Đăng kiểm',
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Expanded(
                      child: Text('Chu kỳ', style: TextStyle(fontSize: 12)),
                    ),
                    _SetupFrequencyToggle(
                      value: frequency,
                      onChanged: (next) =>
                          setDialogState(() => frequency = next),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: amountCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: frequency == CostFrequency.yearly
                        ? 'Số tiền / năm (VNĐ)'
                        : 'Số tiền / tháng (VNĐ)',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: startMonthCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Áp dụng từ tháng',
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
                final startM = (int.tryParse(startMonthCtrl.text) ?? 1).clamp(
                  1,
                  240,
                );
                if (name.isEmpty || amt <= 0) return;
                cubit.addRecurringCost(
                  RecurringCostItem(
                    id: const Uuid().v4(),
                    name: name,
                    amount: amt,
                    frequency: frequency,
                    startMonth: startM,
                  ),
                );
                Navigator.of(ctx).pop();
              },
              child: const Text('Thêm'),
            ),
          ],
        ),
      ),
    );
  }
}
