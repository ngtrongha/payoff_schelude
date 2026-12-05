import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/models/models.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/hairline_card.dart';
import '../../bloc/dashboard_bloc.dart';
import '../../bloc/dashboard_event.dart';

/// Displays recent real transactions and savings fund operations with delete support.
class RecentActivityCard extends StatelessWidget {
  const RecentActivityCard({super.key, required this.bundle});

  final PayoffDataBundle bundle;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final entries = <_ActivityEntry>[
      for (final log in bundle.savingsLogs)
        _ActivityEntry(
          id: log.id,
          isSavings: true,
          isPositive: log.type != SavingsLogType.withdraw,
          title: switch (log.type) {
            SavingsLogType.deposit => 'Nạp vào Quỹ để dành',
            SavingsLogType.withdraw => 'Rút từ Quỹ để dành',
            SavingsLogType.monthlySurplus => 'Chốt dư tháng vào Quỹ',
          },
          subtitle: log.note.isEmpty
              ? AppFormatters.formatDate(log.date)
              : '${AppFormatters.formatDate(log.date)} · ${log.note}',
          date: log.date,
          signedAmount:
              log.type == SavingsLogType.withdraw ? -log.amount : log.amount,
        ),
      for (final tx in bundle.transactions)
        _ActivityEntry(
          id: tx.id,
          isSavings: false,
          isPositive: tx.type == TransactionType.income,
          title: tx.category,
          subtitle: tx.note.isEmpty
              ? AppFormatters.formatDate(tx.date)
              : '${AppFormatters.formatDate(tx.date)} · ${tx.note}',
          date: tx.date,
          signedAmount:
              tx.type == TransactionType.income ? tx.amount : -tx.amount,
        ),
    ]..sort((a, b) => b.date.compareTo(a.date));

    final visible = entries.take(6).toList();

    return HairlineCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Hoạt động gần đây',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Text(
                '${entries.length} mục',
                style: AppTypography.mono(
                  context,
                  fontSize: 12,
                  color: palette.textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (visible.isEmpty)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: palette.raised,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: palette.hairline),
              ),
              child: Text(
                'Chưa có hoạt động thu/chi hay nạp Quỹ. Bấm nút + bên dưới để ghi nhận khoản đầu tiên.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            )
          else
            for (var i = 0; i < visible.length; i++) ...[
              _ActivityRow(
                entry: visible[i],
                onDelete: () => _confirmDelete(context, visible[i]),
              ),
              if (i < visible.length - 1) ...[
                const SizedBox(height: 8),
                Divider(color: palette.hairline),
                const SizedBox(height: 8),
              ],
            ],
        ],
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    _ActivityEntry entry,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Xóa bản ghi'),
        content: Text(
          'Xóa "${entry.title}" (${AppFormatters.formatVnd(entry.signedAmount.abs())}) và tính lại ngày sạch nợ?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      final bloc = context.read<DashboardBloc>();
      if (entry.isSavings) {
        bloc.add(DashboardEvent.deleteSavingsLog(entry.id));
      } else {
        bloc.add(DashboardEvent.deleteTransaction(entry.id));
      }
    }
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.entry, required this.onDelete});

  final _ActivityEntry entry;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final amountColor =
        entry.isPositive ? palette.positive : palette.negative;

    return Row(
      children: [
        Icon(
          entry.isSavings
              ? LucideIcons.wallet
              : (entry.isPositive
                    ? LucideIcons.arrowDownLeft
                    : LucideIcons.arrowUpRight),
          size: 16,
          color: entry.isSavings ? palette.accent : palette.textSecondary,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: palette.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                entry.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          AppFormatters.formatVnd(entry.signedAmount, includeSign: true),
          style: AppTypography.mono(
            context,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: amountColor,
          ),
        ),
        IconButton(
          onPressed: onDelete,
          icon: Icon(LucideIcons.trash2, size: 15, color: palette.textMuted),
          tooltip: 'Xóa',
          constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
          padding: EdgeInsets.zero,
        ),
      ],
    );
  }
}

class _ActivityEntry {
  const _ActivityEntry({
    required this.id,
    required this.isSavings,
    required this.isPositive,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.signedAmount,
  });

  final String id;
  final bool isSavings;
  final bool isPositive;
  final String title;
  final String subtitle;
  final DateTime date;
  final double signedAmount;
}
