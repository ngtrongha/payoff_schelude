import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/default_seed_constants.dart';
import '../../../core/engine/free_charging_evaluator.dart';
import '../../../core/models/free_charging_program.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';

/// Dialog for creating or editing a [FreeChargingProgram].
class FreeChargingProgramDialog extends StatefulWidget {
  const FreeChargingProgramDialog({super.key, this.existing});

  final FreeChargingProgram? existing;

  static Future<FreeChargingProgram?> show(
    BuildContext context, {
    FreeChargingProgram? existing,
  }) {
    return showDialog<FreeChargingProgram>(
      context: context,
      builder: (_) => FreeChargingProgramDialog(existing: existing),
    );
  }

  @override
  State<FreeChargingProgramDialog> createState() =>
      _FreeChargingProgramDialogState();
}

class _FreeChargingProgramDialogState extends State<FreeChargingProgramDialog> {
  static const _uuid = Uuid();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _limitCtrl;
  late final TextEditingController _noteCtrl;

  late List<FreeChargingTimeSlot> _slots;
  late Set<int> _daysOfWeek;
  late FreeChargeScope _scope;
  DateTime? _expiresAt;
  late bool _isEnabled;
  String? _error;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? '');
    _limitCtrl = TextEditingController(
      text: e?.monthlyFreeSessionLimit == null
          ? ''
          : e!.monthlyFreeSessionLimit.toString(),
    );
    _noteCtrl = TextEditingController(text: e?.note ?? '');
    _slots = e == null || e.timeSlots.isEmpty
        ? [
            const FreeChargingTimeSlot(
              startMinutes: 22 * 60,
              endMinutes: 6 * 60,
            ),
          ]
        : [...e.timeSlots];
    _daysOfWeek = e == null ? {1, 2, 3, 4, 5, 6, 7} : e.daysOfWeek.toSet();
    _scope = e?.chargerScope ?? FreeChargeScope.all;
    _expiresAt = e?.expiresAt;
    _isEnabled = e?.isEnabled ?? true;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _limitCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickTime({
    required int index,
    required bool isStart,
  }) async {
    final slot = _slots[index];
    final initialTotal = isStart
        ? slot.startMinutes
        : (slot.endMinutes >= 1440 ? 0 : slot.endMinutes);
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: initialTotal ~/ 60,
        minute: initialTotal % 60,
      ),
    );
    if (picked == null) return;
    final pickedMinutes = picked.hour * 60 + picked.minute;
    setState(() {
      if (isStart) {
        _slots[index] = slot.copyWith(startMinutes: pickedMinutes);
      } else {
        final nextEnd =
            (slot.startMinutes == 0 && pickedMinutes == 0) ? 1440 : pickedMinutes;
        _slots[index] = slot.copyWith(endMinutes: nextEnd);
      }
      _error = null;
    });
  }

  Future<void> _pickExpiryDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _expiresAt ?? now.add(const Duration(days: 90)),
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 15),
    );
    if (picked != null) {
      setState(() => _expiresAt = DateTime(picked.year, picked.month, picked.day));
    }
  }

  void _onSave() {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      setState(() => _error = 'Vui lòng nhập tên chương trình');
      return;
    }
    if (_daysOfWeek.isEmpty) {
      setState(() => _error = 'Vui lòng chọn ít nhất 1 thứ áp dụng');
      return;
    }
    if (_slots.isEmpty) {
      setState(() => _error = 'Vui lòng thêm ít nhất 1 khung giờ');
      return;
    }

    final parsedLimit = int.tryParse(_limitCtrl.text.trim());
    final limit = (parsedLimit != null && parsedLimit > 0) ? parsedLimit : null;
    final sortedDays = _daysOfWeek.toList()..sort();

    final program = FreeChargingProgram(
      id: widget.existing?.id ?? _uuid.v4(),
      name: name,
      timeSlots: _slots,
      daysOfWeek: sortedDays,
      expiresAt: _expiresAt,
      chargerScope: _scope,
      monthlyFreeSessionLimit: limit,
      note: _noteCtrl.text.trim(),
      isEnabled: _isEnabled,
    );
    Navigator.of(context).pop(program);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return AlertDialog(
      title: Text(
        widget.existing == null
            ? 'Thêm chương trình miễn phí'
            : 'Sửa chương trình miễn phí',
      ),
      content: SizedBox(
        width: 360,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.existing == null) ...[
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final preset in DefaultSeedConstants.freeChargingPresets)
                      ActionChip(
                        label: Text(
                          preset.name,
                          style: const TextStyle(fontSize: 11),
                        ),
                        onPressed: () {
                          _nameCtrl.text = preset.name;
                          setState(() {
                            _slots = [
                              for (final s in preset.slots)
                                FreeChargingTimeSlot(
                                  startMinutes: s.startMinutes,
                                  endMinutes: s.endMinutes,
                                ),
                            ];
                            _daysOfWeek = preset.daysOfWeek.toSet();
                            _scope = FreeChargeScope.all;
                            _error = null;
                          });
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
              TextField(
                key: const Key('free_program_name_field'),
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Tên chương trình',
                  hintText: 'Ví dụ: V-Green miễn phí đêm',
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Đang theo dõi',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: palette.textPrimary,
                      ),
                    ),
                  ),
                  Switch(
                    value: _isEnabled,
                    activeThumbColor: palette.accent,
                    onChanged: (v) => setState(() => _isEnabled = v),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Ngày áp dụng',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  _PresetChip(
                    label: 'Hằng ngày',
                    selected: _daysOfWeek.length == 7,
                    onTap: () => setState(() {
                      _daysOfWeek = {1, 2, 3, 4, 5, 6, 7};
                      _error = null;
                    }),
                  ),
                  _PresetChip(
                    label: 'T2–T6',
                    selected: _daysOfWeek.length == 5 &&
                        !_daysOfWeek.contains(6) &&
                        !_daysOfWeek.contains(7),
                    onTap: () => setState(() {
                      _daysOfWeek = {1, 2, 3, 4, 5};
                      _error = null;
                    }),
                  ),
                  _PresetChip(
                    label: 'T7–CN',
                    selected: _daysOfWeek.length == 2 &&
                        _daysOfWeek.contains(6) &&
                        _daysOfWeek.contains(7),
                    onTap: () => setState(() {
                      _daysOfWeek = {6, 7};
                      _error = null;
                    }),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (var d = 1; d <= 7; d++)
                    _DayChip(
                      label: FreeChargingEvaluator.weekdayLabel(d),
                      selected: _daysOfWeek.contains(d),
                      onTap: () => setState(() {
                        if (_daysOfWeek.contains(d)) {
                          _daysOfWeek.remove(d);
                        } else {
                          _daysOfWeek.add(d);
                        }
                        _error = null;
                      }),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Khung giờ miễn phí',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  TextButton(
                    onPressed: () => setState(() {
                      _slots = [
                        const FreeChargingTimeSlot(
                          startMinutes: 0,
                          endMinutes: 1440,
                        ),
                      ];
                      _error = null;
                    }),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      minimumSize: const Size(0, 32),
                    ),
                    child: Text(
                      'Cả ngày 24h',
                      style: TextStyle(fontSize: 11, color: palette.accent),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              for (var i = 0; i < _slots.length; i++) ...[
                _TimeSlotRow(
                  slot: _slots[i],
                  canDelete: _slots.length > 1,
                  onPickStart: () => _pickTime(index: i, isStart: true),
                  onPickEnd: () => _pickTime(index: i, isStart: false),
                  onDelete: () => setState(() => _slots.removeAt(i)),
                ),
                const SizedBox(height: 6),
              ],
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => setState(() {
                    _slots.add(
                      const FreeChargingTimeSlot(
                        startMinutes: 11 * 60,
                        endMinutes: 14 * 60,
                      ),
                    );
                    _error = null;
                  }),
                  icon: Icon(LucideIcons.plus, size: 14, color: palette.accent),
                  label: Text(
                    'Thêm khung giờ',
                    style: TextStyle(fontSize: 12, color: palette.accent),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Loại trụ áp dụng',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: palette.raised,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: palette.hairline),
                ),
                child: Row(
                  children: [
                    for (final scope in FreeChargeScope.values)
                      Expanded(
                        child: InkWell(
                          onTap: () => setState(() => _scope = scope),
                          borderRadius: BorderRadius.circular(7),
                          child: Container(
                            height: 36,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: _scope == scope
                                  ? palette.card
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(7),
                              border: _scope == scope
                                  ? Border.all(color: palette.hairline)
                                  : null,
                            ),
                            child: Text(
                              FreeChargingEvaluator.formatScopeLabel(scope)
                                  .replaceFirst('Tất cả trụ', 'Tất cả')
                                  .replaceFirst('Chỉ ', ''),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: _scope == scope
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: _scope == scope
                                    ? palette.textPrimary
                                    : palette.textMuted,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: _pickExpiryDate,
                borderRadius: BorderRadius.circular(10),
                child: Container(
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
                      Icon(
                        LucideIcons.calendar,
                        size: 16,
                        color: palette.textSecondary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hạn chương trình',
                              style: TextStyle(
                                fontSize: 11,
                                color: palette.textMuted,
                              ),
                            ),
                            Text(
                              _expiresAt == null
                                  ? 'Không giới hạn'
                                  : AppFormatters.formatDate(_expiresAt!),
                              style: AppTypography.mono(context, fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                      if (_expiresAt != null)
                        IconButton(
                          onPressed: () => setState(() => _expiresAt = null),
                          icon: Icon(
                            LucideIcons.x,
                            size: 16,
                            color: palette.textMuted,
                          ),
                          tooltip: 'Bỏ ngày hết hạn',
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _limitCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Giới hạn lượt miễn phí/tháng (tùy chọn)',
                  hintText: 'Để trống nếu không giới hạn',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _noteCtrl,
                decoration: const InputDecoration(
                  labelText: 'Ghi chú điều kiện',
                  hintText: 'Ví dụ: Áp dụng trạm V-Green công cộng',
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(
                  _error!,
                  style: TextStyle(fontSize: 12, color: palette.negative),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Hủy'),
        ),
        FilledButton(
          key: const Key('save_free_program_button'),
          style: FilledButton.styleFrom(
            backgroundColor: palette.accent,
            foregroundColor: palette.onAccent,
          ),
          onPressed: _onSave,
          child: const Text('Lưu'),
        ),
      ],
    );
  }
}

class _TimeSlotRow extends StatelessWidget {
  const _TimeSlotRow({
    required this.slot,
    required this.canDelete,
    required this.onPickStart,
    required this.onPickEnd,
    required this.onDelete,
  });

  final FreeChargingTimeSlot slot;
  final bool canDelete;
  final VoidCallback onPickStart;
  final VoidCallback onPickEnd;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final tag = slot.isAllDay
        ? 'Cả ngày'
        : (slot.crossesMidnight ? 'Qua đêm' : null);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: palette.raised,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: palette.hairline),
      ),
      child: Row(
        children: [
          _TimePill(
            text: FreeChargingTimeSlot.formatMinutes(slot.startMinutes),
            onTap: onPickStart,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Text('→'),
          ),
          _TimePill(
            text: FreeChargingTimeSlot.formatMinutes(slot.endMinutes),
            onTap: onPickEnd,
          ),
          if (tag != null) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: palette.accent.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                tag,
                style: TextStyle(fontSize: 10, color: palette.accent),
              ),
            ),
          ],
          const Spacer(),
          if (canDelete)
            IconButton(
              onPressed: onDelete,
              icon: Icon(
                LucideIcons.trash2,
                size: 15,
                color: palette.textMuted,
              ),
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              padding: EdgeInsets.zero,
              tooltip: 'Xóa khung giờ',
            ),
        ],
      ),
    );
  }
}

class _TimePill extends StatelessWidget {
  const _TimePill({required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: palette.card,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: palette.hairline),
        ),
        child: Text(
          text,
          style: AppTypography.mono(
            context,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _PresetChip extends StatelessWidget {
  const _PresetChip({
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
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? palette.accent.withValues(alpha: 0.14) : palette.raised,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: selected ? palette.accent : palette.hairline,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? palette.accent : palette.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _DayChip extends StatelessWidget {
  const _DayChip({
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
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 38,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? palette.accent : palette.raised,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? palette.accent : palette.hairline,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: selected ? palette.onAccent : palette.textSecondary,
          ),
        ),
      ),
    );
  }
}
