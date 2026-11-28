import 'package:flutter/material.dart';
import 'app_palette.dart';

/// Centralized text styles. Pass the active [AppPalette] in so colors
/// automatically adapt to light/dark mode — call these as
/// `AppTextStyles.h1(palette)` inside a build method.
class AppTextStyles {
  AppTextStyles._();

  static TextStyle h1(AppPalette p) => TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: p.textPrimary,
    letterSpacing: -0.5,
    height: 1.2,
  );

  static TextStyle h2(AppPalette p) => TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: p.textPrimary,
    letterSpacing: -0.3,
    height: 1.25,
  );

  static TextStyle h3(AppPalette p) => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: p.textPrimary,
    height: 1.3,
  );

  static TextStyle bodyLarge(AppPalette p) => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: p.textPrimary,
    height: 1.5,
  );

  static TextStyle body(AppPalette p) => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: p.textPrimary,
    height: 1.5,
  );

  static TextStyle bodySmall(AppPalette p) => TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: p.textSecondary,
    height: 1.45,
  );

  static TextStyle caption(AppPalette p) => TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: p.textMuted,
    height: 1.4,
  );

  static TextStyle button(AppPalette p) => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: const Color(0xFF1E293B),
    letterSpacing: 0.2,
  );

  static TextStyle price(AppPalette p, {Color? color}) => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: color ?? p.brandOrange,
  );

  static TextStyle label(AppPalette p) => TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: p.textSecondary,
    letterSpacing: 0.3,
  );
}
