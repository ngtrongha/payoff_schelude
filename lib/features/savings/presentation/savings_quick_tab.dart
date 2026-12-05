import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/hairline_card.dart';
import '../bloc/savings_cubit.dart';
import '../bloc/savings_state.dart';

class SavingsQuickTab extends StatefulWidget {
  const SavingsQuickTab({super.key});

  @override
  State<SavingsQuickTab> createState() => _SavingsQuickTabState();
}

class _SavingsQuickTabState extends State<SavingsQuickTab> {
  late final TextEditingController _amountController;
  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final initialAmount = context.read<SavingsCubit>().state.amount;
    _amountController = TextEditingController(
      text: initialAmount > 0 ? initialAmount.round().toString() : '',
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _syncAmountController(double amount) {
    final text = amount <= 0 ? '' : amount.round().toString();
    if (_amountController.text != text) {
      _amountController.value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return BlocConsumer<SavingsCubit, SavingsState>(
      listenWhen: (prev, curr) => prev.submitted != curr.submitted,
      listener: (context, state) {
        if (state.submitted && context.mounted) {
          Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) {
        final cubit = context.read<SavingsCubit>();
        final preview = state.previewProjection;
        final delta = state.previewMonthsDelta;
        final deltaColor = delta > 0
            ? palette.positive
            : (delta < 0 ? palette.negative : palette.textSecondary);
        final deltaLabel = delta > 0
            ? 'Rút ngắn $delta tháng'
            : (delta < 0 ? 'Chậm thêm ${delta.abs()} tháng' : 'Giữ nguyên mốc');

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                for (final mode in const [
                  (mode: SavingsOperationMode.deposit, label: 'Nạp thêm'),
                  (mode: SavingsOperationMode.withdraw, label: 'Rút bớt'),
                  (mode: SavingsOperationMode.reconcile, label: 'Chỉnh số dư'),
                ]) ...[
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        cubit.setMode(mode.mode);
                        _syncAmountController(cubit.state.amount);
                      },
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: state.mode == mode.mode
                              ? palette.accent.withValues(alpha: 0.12)
                              : palette.raised,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: state.mode == mode.mode
                                ? palette.accent
                                : palette.hairline,
                          ),
                        ),
                        child: Text(
                          mode.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: state.mode == mode.mode
                                ? palette.accent
                                : palette.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (mode.mode != SavingsOperationMode.reconcile)
                    const SizedBox(width: 8),
                ],
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: palette.raised,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: palette.hairline),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          switch (state.mode) {
                            SavingsOperationMode.deposit => 'Số tiền nạp thêm',
                            SavingsOperationMode.withdraw => 'Số tiền rút bớt',
                            SavingsOperationMode.reconcile =>
                              'Số dư quỹ thực tế mới',
                          },
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Hiện có: ${AppFormatters.formatVnd(state.currentBalance)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.mono(
                            context,
                            fontSize: 11,
                            color: palette.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          key: const Key('savings_amount_field'),
                          controller: _amountController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          style: AppTypography.mono(
                            context,
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: InputDecoration(
                            hintText: '0',
                            hintStyle: AppTypography.mono(
                              context,
                              fontSize: 28,
                              fontWeight: FontWeight.w500,
                              color: palette.textMuted,
                            ),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            filled: false,
                            contentPadding: EdgeInsets.zero,
                          ),
                          onChanged: (value) {
                            final parsed = double.tryParse(value) ?? 0.0;
                            cubit.setAmount(parsed);
                          },
                        ),
                      ),
                      Text(
                        '₫',
                        style: AppTypography.mono(
                          context,
                          fontSize: 22,
                          color: palette.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                for (final item in const [
                  (label: '+1 tr', value: 1000000.0),
                  (label: '+2 tr', value: 2000000.0),
                  (label: '+5 tr', value: 5000000.0),
                  (label: '+10 tr', value: 10000000.0),
                ]) ...[
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        cubit.addAmount(item.value);
                        _syncAmountController(cubit.state.amount);
                      },
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: palette.raised,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: palette.hairline),
                        ),
                        child: Text(
                          item.label,
                          style: AppTypography.mono(
                            context,
                            fontSize: 13,
                            color: palette.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (item.value != 10000000.0) const SizedBox(width: 8),
                ],
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                InkWell(
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: state.date,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2040),
                    );
                    if (picked != null) cubit.setDate(picked);
                  },
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    height: 44,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: palette.raised,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: palette.hairline),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          LucideIcons.calendar,
                          size: 16,
                          color: palette.textSecondary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          AppFormatters.formatDate(state.date),
                          style: AppTypography.mono(context, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: TextField(
                      controller: _noteController,
                      style: const TextStyle(fontSize: 13),
                      decoration: const InputDecoration(
                        hintText: 'Ghi chú (vd: Thưởng tháng 12)',
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                      onChanged: cubit.setNote,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            HairlineCard(
              backgroundColor: palette.raised,
              radius: 12,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              leftAccentColor: delta < 0 ? palette.negative : palette.accent,
              child: Column(
                children: [
                  _PreviewRow(
                    label: 'Quỹ mới sau cập nhật',
                    value: AppFormatters.formatVnd(state.previewNewBalance),
                  ),
                  const SizedBox(height: 6),
                  _PreviewRow(
                    label: 'Ngày sạch nợ mới',
                    value: preview == null
                        ? '--'
                        : AppFormatters.formatMonthYear(
                            preview.estimatedPayoffDate,
                          ),
                  ),
                  const SizedBox(height: 6),
                  _PreviewRow(
                    label: 'Thay đổi lộ trình',
                    value: deltaLabel,
                    valueColor: deltaColor,
                  ),
                ],
              ),
            ),
            if (state.errorMessage != null) ...[
              const SizedBox(height: 8),
              Text(
                state.errorMessage!,
                style: TextStyle(fontSize: 12, color: palette.negative),
              ),
            ],
            const SizedBox(height: 16),
            SizedBox(
              height: 48,
              child: FilledButton(
                key: const Key('save_savings_button'),
                style: FilledButton.styleFrom(
                  backgroundColor: palette.accent,
                  foregroundColor: palette.onAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: state.isSubmitting ? null : cubit.submit,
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
                        state.mode == SavingsOperationMode.reconcile
                            ? 'Cập nhật số dư Quỹ'
                            : 'Lưu vào Quỹ',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PreviewRow extends StatelessWidget {
  const _PreviewRow({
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
            style: TextStyle(fontSize: 13, color: palette.textSecondary),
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
