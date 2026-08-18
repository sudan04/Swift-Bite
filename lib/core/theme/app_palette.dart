import 'package:flutter/material.dart';

/// SwiftBite color palette.
///
/// Three role accent colors run through the whole app:
///   • Customer  → Orange  (#F97316)
///   • Owner     → Green   (#16A34A)
///   • Rider     → Blue    (#2563EB)
///
/// Each color below has a Light and Dark variant. Use [AppPalette.of(context)]
/// or the `Theme.of(context).extension<AppPalette>()` pattern to read the
/// currently active palette inside widgets, so colors automatically flip
/// when the user switches between light and dark mode.
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.brandOrange,
    required this.brandOrangeLight,
    required this.brandOrangeMid,
    required this.brandOrangeDark,
    required this.brandGreen,
    required this.brandGreenLight,
    required this.brandGreenMid,
    required this.brandGreenDark,
    required this.brandBlue,
    required this.brandBlueLight,
    required this.brandBlueMid,
    required this.brandBlueDark,
    required this.brandPurple,
    required this.brandPurpleLight,
    required this.brandYellow,
    required this.brandRed,
    required this.brandRedLight,
    required this.surface1,
    required this.surface2,
    required this.bgScaffold,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.border,
    required this.borderStrong,
  });

  // ── Customer (Orange) ──
  final Color brandOrange;
  final Color brandOrangeLight;
  final Color brandOrangeMid;
  final Color brandOrangeDark;

  // ── Restaurant Owner (Green) ──
  final Color brandGreen;
  final Color brandGreenLight;
  final Color brandGreenMid;
  final Color brandGreenDark;

  // ── Rider (Blue) ──
  final Color brandBlue;
  final Color brandBlueLight;
  final Color brandBlueMid;
  final Color brandBlueDark;

  // ── Misc brand accents ──
  final Color brandPurple; // Khalti
  final Color brandPurpleLight;
  final Color brandYellow; // ratings/stars
  final Color brandRed; // errors / reject
  final Color brandRedLight;

  // ── Neutral surfaces & text ──
  final Color surface1; // card / input fill
  final Color surface2; // elevated card / app bar
  final Color bgScaffold; // page background
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color border;
  final Color borderStrong;

  // ─────────────────────────────────────────────
  // LIGHT THEME
  // ─────────────────────────────────────────────
  static const light = AppPalette(
    brandOrange: Color(0xFFF97316),
    brandOrangeLight: Color(0xFFFFF7ED),
    brandOrangeMid: Color(0xFFFED7AA),
    brandOrangeDark: Color(0xFFC2410C),

    brandGreen: Color(0xFF16A34A),
    brandGreenLight: Color(0xFFF0FDF4),
    brandGreenMid: Color(0xFFBBF7D0),
    brandGreenDark: Color(0xFF15803D),

    brandBlue: Color(0xFF2563EB),
    brandBlueLight: Color(0xFFEFF6FF),
    brandBlueMid: Color(0xFFBFDBFE),
    brandBlueDark: Color(0xFF1D4ED8),

    brandPurple: Color(0xFF7C3AED),
    brandPurpleLight: Color(0xFFF5F3FF),
    brandYellow: Color(0xFFF59E0B),
    brandRed: Color(0xFFEF4444),
    brandRedLight: Color(0xFFFEF2F2),

    surface1: Color(0xFFF1F5F9),
    surface2: Color(0xFFFFFFFF),
    bgScaffold: Color(0xFFF8F9FB),
    textPrimary: Color(0xFF1E293B),
    textSecondary: Color(0xFF64748B),
    textMuted: Color(0xFF94A3B8),
    border: Color.fromARGB(217, 114, 110, 110),
    borderStrong: Color(0xFFCBD5E1),
  );

  // ─────────────────────────────────────────────
  // DARK THEME
  // ─────────────────────────────────────────────
  static const dark = AppPalette(
    brandOrange: Color(0xFFFB923C),
    brandOrangeLight: Color(0xFF3A2412),
    brandOrangeMid: Color(0xFF5C3617),
    brandOrangeDark: Color(0xFFFDBA74),

    brandGreen: Color(0xFF4ADE80),
    brandGreenLight: Color(0xFF142E1E),
    brandGreenMid: Color(0xFF1F4A2E),
    brandGreenDark: Color(0xFF86EFAC),

    brandBlue: Color(0xFF60A5FA),
    brandBlueLight: Color(0xFF15233D),
    brandBlueMid: Color(0xFF1E3A66),
    brandBlueDark: Color(0xFF93C5FD),

    brandPurple: Color(0xFFA78BFA),
    brandPurpleLight: Color(0xFF241B3D),
    brandYellow: Color(0xFFFBBF24),
    brandRed: Color(0xFFF87171),
    brandRedLight: Color(0xFF3A1717),

    surface1: Color(0xFF1E2536),
    surface2: Color(0xFF161B2B),
    bgScaffold: Color(0xFF0E1220),
    textPrimary: Color(0xFFF1F5F9),
    textSecondary: Color(0xFFB0B9C9),
    textMuted: Color(0xFF7C8696),
    border: Color(0xFF2C3447),
    borderStrong: Color(0xFF3E4863),
  );

  @override
  AppPalette copyWith({
    Color? brandOrange,
    Color? brandOrangeLight,
    Color? brandOrangeMid,
    Color? brandOrangeDark,
    Color? brandGreen,
    Color? brandGreenLight,
    Color? brandGreenMid,
    Color? brandGreenDark,
    Color? brandBlue,
    Color? brandBlueLight,
    Color? brandBlueMid,
    Color? brandBlueDark,
    Color? brandPurple,
    Color? brandPurpleLight,
    Color? brandYellow,
    Color? brandRed,
    Color? brandRedLight,
    Color? surface1,
    Color? surface2,
    Color? bgScaffold,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? border,
    Color? borderStrong,
  }) {
    return AppPalette(
      brandOrange: brandOrange ?? this.brandOrange,
      brandOrangeLight: brandOrangeLight ?? this.brandOrangeLight,
      brandOrangeMid: brandOrangeMid ?? this.brandOrangeMid,
      brandOrangeDark: brandOrangeDark ?? this.brandOrangeDark,
      brandGreen: brandGreen ?? this.brandGreen,
      brandGreenLight: brandGreenLight ?? this.brandGreenLight,
      brandGreenMid: brandGreenMid ?? this.brandGreenMid,
      brandGreenDark: brandGreenDark ?? this.brandGreenDark,
      brandBlue: brandBlue ?? this.brandBlue,
      brandBlueLight: brandBlueLight ?? this.brandBlueLight,
      brandBlueMid: brandBlueMid ?? this.brandBlueMid,
      brandBlueDark: brandBlueDark ?? this.brandBlueDark,
      brandPurple: brandPurple ?? this.brandPurple,
      brandPurpleLight: brandPurpleLight ?? this.brandPurpleLight,
      brandYellow: brandYellow ?? this.brandYellow,
      brandRed: brandRed ?? this.brandRed,
      brandRedLight: brandRedLight ?? this.brandRedLight,
      surface1: surface1 ?? this.surface1,
      surface2: surface2 ?? this.surface2,
      bgScaffold: bgScaffold ?? this.bgScaffold,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      brandOrange: Color.lerp(brandOrange, other.brandOrange, t)!,
      brandOrangeLight: Color.lerp(
        brandOrangeLight,
        other.brandOrangeLight,
        t,
      )!,
      brandOrangeMid: Color.lerp(brandOrangeMid, other.brandOrangeMid, t)!,
      brandOrangeDark: Color.lerp(brandOrangeDark, other.brandOrangeDark, t)!,
      brandGreen: Color.lerp(brandGreen, other.brandGreen, t)!,
      brandGreenLight: Color.lerp(brandGreenLight, other.brandGreenLight, t)!,
      brandGreenMid: Color.lerp(brandGreenMid, other.brandGreenMid, t)!,
      brandGreenDark: Color.lerp(brandGreenDark, other.brandGreenDark, t)!,
      brandBlue: Color.lerp(brandBlue, other.brandBlue, t)!,
      brandBlueLight: Color.lerp(brandBlueLight, other.brandBlueLight, t)!,
      brandBlueMid: Color.lerp(brandBlueMid, other.brandBlueMid, t)!,
      brandBlueDark: Color.lerp(brandBlueDark, other.brandBlueDark, t)!,
      brandPurple: Color.lerp(brandPurple, other.brandPurple, t)!,
      brandPurpleLight: Color.lerp(
        brandPurpleLight,
        other.brandPurpleLight,
        t,
      )!,
      brandYellow: Color.lerp(brandYellow, other.brandYellow, t)!,
      brandRed: Color.lerp(brandRed, other.brandRed, t)!,
      brandRedLight: Color.lerp(brandRedLight, other.brandRedLight, t)!,
      surface1: Color.lerp(surface1, other.surface1, t)!,
      surface2: Color.lerp(surface2, other.surface2, t)!,
      bgScaffold: Color.lerp(bgScaffold, other.bgScaffold, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
    );
  }

  /// Convenience getter — call `AppPalette.of(context)` from any widget.
  static AppPalette of(BuildContext context) {
    return Theme.of(context).extension<AppPalette>() ?? AppPalette.light;
  }

  /// Returns the correct brand accent color for a given user role.
  /// Useful for role-aware widgets (e.g. a status badge that should be
  /// orange for customers, green for owners, blue for riders).
  Color forRole(String role) {
    switch (role) {
      case 'restaurant_owner':
        return brandGreen;
      case 'rider':
        return brandBlue;
      case 'customer':
      default:
        return brandOrange;
    }
  }
}
