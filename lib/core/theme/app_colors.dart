import 'package:material_ui/material_ui.dart';

/// Semantic color palette following the `unslop` Graphite + EV Emerald tokens.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.card,
    required this.raised,
    required this.navBar,
    required this.hairline,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accent,
    required this.onAccent,
    required this.positive,
    required this.positiveSurface,
    required this.negative,
    required this.negativeSurface,
  });

  final Color background;
  final Color card;
  final Color raised;
  final Color navBar;
  final Color hairline;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color accent;
  final Color onAccent;
  final Color positive;
  final Color positiveSurface;
  final Color negative;
  final Color negativeSurface;

  static const AppPalette dark = AppPalette(
    background: Color(0xFF141415),
    card: Color(0xFF19191B),
    raised: Color(0xFF232325),
    navBar: Color(0xFF0F0F10),
    hairline: Color(0x14EDEDED), // #EDEDED @ 8%
    textPrimary: Color(0xFFEDEDED),
    textSecondary: Color(0xFFA1A1A6),
    textMuted: Color(0xFF85858B),
    accent: Color(0xFF10B981),
    onAccent: Color(0xFF052E16),
    positive: Color(0xFF4CC38A),
    positiveSurface: Color(0x1F4CC38A),
    negative: Color(0xFFE5484D),
    negativeSurface: Color(0x1FE5484D),
  );

  static const AppPalette light = AppPalette(
    background: Color(0xFFFAFAFA),
    card: Color(0xFFFFFFFF),
    raised: Color(0xFFF4F4F5),
    navBar: Color(0xFFFFFFFF),
    hairline: Color(0x14171717), // #171717 @ 8%
    textPrimary: Color(0xFF171717),
    textSecondary: Color(0xFF525252),
    textMuted: Color(0xFF737373),
    accent: Color(0xFF059669),
    onAccent: Color(0xFFFFFFFF),
    positive: Color(0xFF16A34A),
    positiveSurface: Color(0x1A16A34A),
    negative: Color(0xFFDC2626),
    negativeSurface: Color(0x1ADC2626),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? card,
    Color? raised,
    Color? navBar,
    Color? hairline,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accent,
    Color? onAccent,
    Color? positive,
    Color? positiveSurface,
    Color? negative,
    Color? negativeSurface,
  }) {
    return AppPalette(
      background: background ?? this.background,
      card: card ?? this.card,
      raised: raised ?? this.raised,
      navBar: navBar ?? this.navBar,
      hairline: hairline ?? this.hairline,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      positive: positive ?? this.positive,
      positiveSurface: positiveSurface ?? this.positiveSurface,
      negative: negative ?? this.negative,
      negativeSurface: negativeSurface ?? this.negativeSurface,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      card: Color.lerp(card, other.card, t)!,
      raised: Color.lerp(raised, other.raised, t)!,
      navBar: Color.lerp(navBar, other.navBar, t)!,
      hairline: Color.lerp(hairline, other.hairline, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      positive: Color.lerp(positive, other.positive, t)!,
      positiveSurface: Color.lerp(positiveSurface, other.positiveSurface, t)!,
      negative: Color.lerp(negative, other.negative, t)!,
      negativeSurface: Color.lerp(negativeSurface, other.negativeSurface, t)!,
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.dark;
}
