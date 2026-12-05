import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Quiet surface card with 16px radius and 1px hairline border.
class HairlineCard extends StatelessWidget {
  const HairlineCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.backgroundColor,
    this.borderColor,
    this.leftAccentColor,
    this.radius = 16,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? leftAccentColor;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? palette.card,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor ?? palette.hairline),
      ),
      clipBehavior: Clip.antiAlias,
      child: leftAccentColor == null
          ? Padding(padding: padding, child: child)
          : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(width: 3, color: leftAccentColor),
                  Expanded(child: Padding(padding: padding, child: child)),
                ],
              ),
            ),
    );
  }
}
