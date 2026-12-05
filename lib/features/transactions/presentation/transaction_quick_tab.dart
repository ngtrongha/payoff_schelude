import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/constants/default_seed_constants.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../bloc/quick_log_cubit.dart';
import '../bloc/quick_log_state.dart';

class TransactionQuickTab extends StatefulWidget {
  const TransactionQuickTab({super.key});

  @override
  State<TransactionQuickTab> createState() => _TransactionQuickTabState();
}

class _TransactionQuickTabState extends State<TransactionQuickTab> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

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

    return BlocConsumer<QuickLogCubit, QuickLogState>(
      listenWhen: (prev, curr) => prev.submitted != curr.submitted,
      listener: (context, state) {
        if (state.submitted && context.mounted) {
          Navigator.of(context).pop(true);
        }
      },
      builder: (context, state) {
        final cubit = context.read<QuickLogCubit>();
        final categories = state.type == TransactionType.income
            ? DefaultSeedConstants.incomeCategories
            : DefaultSeedConstants.expenseCategories;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: _ModeButton(
                    icon: LucideIcons.arrowDownLeft,
                    label: 'Thu chạy xe',
                    selected: state.type == TransactionType.income,
                    onTap: () => cubit.setType(TransactionType.income),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ModeButton(
                    icon: LucideIcons.arrowUpRight,
                    label: 'Chi phí phát sinh',
                    selected: state.type == TransactionType.expense,
                    onTap: () => cubit.setType(TransactionType.expense),
                  ),
                ),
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
                  Text(
                    state.type == TransactionType.income
                        ? 'Doanh thu ghi nhận'
                        : 'Số tiền chi phát sinh',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          key: const Key('tx_amount_field'),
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
                      if (state.amount > 0) ...[
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: () {
                            cubit.setAmount(0);
                            _syncAmountController(0);
                          },
                          icon: Icon(
                            LucideIcons.delete,
                            size: 18,
                            color: palette.textMuted,
                          ),
                          tooltip: 'Xóa số tiền',
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                mainAxisExtent: 44,
              ),
              itemBuilder: (context, index) {
                final cat = categories[index];
                final selected = state.category == cat;
                return InkWell(
                  onTap: () => cubit.setCategory(cat),
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: selected
                          ? palette.accent.withValues(alpha: 0.12)
                          : palette.raised,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: selected ? palette.accent : palette.hairline,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            cat,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: selected
                                  ? FontWeight.w500
                                  : FontWeight.w400,
                              color: selected
                                  ? palette.textPrimary
                                  : palette.textSecondary,
                            ),
                          ),
                        ),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: selected
                                ? palette.accent
                                : Colors.transparent,
                            border: selected
                                ? null
                                : Border.all(
                                    color: palette.textMuted,
                                    width: 1.5,
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                for (final item in const [
                  (label: '+200k', value: 200000.0),
                  (label: '+500k', value: 500000.0),
                  (label: '+1 tr', value: 1000000.0),
                  (label: '+2 tr', value: 2000000.0),
                ]) ...[
                  Expanded(
                    child: _QuickAmountChip(
                      label: item.label,
                      onTap: () {
                        cubit.addAmount(item.value);
                        _syncAmountController(state.amount + item.value);
                      },
                    ),
                  ),
                  if (item.value != 2000000.0) const SizedBox(width: 8),
                ],
              ],
            ),
            if (state.type == TransactionType.income) ...[
              const SizedBox(height: 12),
              Container(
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
                      child: Text(
                        'Thuế ${AppFormatters.formatPercent(state.taxRatePercent)}: ${AppFormatters.formatVnd(-state.estimatedTax)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.mono(
                          context,
                          fontSize: 12,
                          color: palette.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Thực nhận: ${AppFormatters.formatVnd(state.estimatedNetImpact)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                        style: AppTypography.mono(
                          context,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: palette.positive,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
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
                        hintText: 'Ghi chú ca chạy',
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
                key: const Key('save_tx_button'),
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
                    : const Text(
                        'Lưu giao dịch',
                        style: TextStyle(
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

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: selected
              ? palette.accent.withValues(alpha: 0.12)
              : palette.raised,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? palette.accent : palette.hairline,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: selected ? palette.accent : palette.textSecondary,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: selected ? palette.accent : palette.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAmountChip extends StatelessWidget {
  const _QuickAmountChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: onTap,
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
          label,
          style: AppTypography.mono(
            context,
            fontSize: 13,
            color: palette.textPrimary,
          ),
        ),
      ),
    );
  }
}
