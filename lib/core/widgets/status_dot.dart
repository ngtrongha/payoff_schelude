import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Signature status indicator: solid dot (`Đã chốt`) vs hollow dot (`Dự phóng`).
class StatusDot extends StatelessWidget {
  const StatusDot({
    super.key,
    required this.isActual,
    this.label,
    this.showLabel = true,
  });

  final bool isActual;
  final String? label;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final dotColor = isActual ? palette.accent : palette.textMuted;
    final text = label ?? (isActual ? 'Đã chốt' : 'Dự phóng');

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActual ? dotColor : Colors.transparent,
            border: isActual ? null : Border.all(color: dotColor, width: 1.5),
          ),
        ),
        if (showLabel) ...[
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: isActual ? palette.positive : palette.textMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
