import 'package:flutter/material.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'app_text_styles.dart';

/// Builds Flutter's [ThemeData] for both light and dark mode, wiring up
/// [AppPalette] as a [ThemeExtension] so any widget can read brand colors via
/// `Theme.of(context).extension<AppPalette>()` (or `AppPalette.of(context)`).
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final palette = AppPalette.light;
    return _buildTheme(palette, Brightness.light);
  }

  static ThemeData get darkTheme {
    final palette = AppPalette.dark;
    return _buildTheme(palette, Brightness.dark);
  }

  static ThemeData _buildTheme(AppPalette p, Brightness brightness) {
    return ThemeData(
      brightness: brightness,
      useMaterial3: true,
      scaffoldBackgroundColor: p.bgScaffold,
      fontFamily: 'Inter',

      colorScheme: ColorScheme(
        brightness: brightness,
        primary: p.brandOrange,
        onPrimary: const Color(0xFF1E293B),
        secondary: p.brandGreen,
        onSecondary: const Color(0xFF1E293B),
        error: p.brandRed,
        onError: const Color(0xFF1E293B),
        surface: p.surface2,
        onSurface: p.textPrimary,
      ),

      // Default accent is the customer orange. Owner/Rider flows
      // override this locally per-screen using AppPalette.forRole().
      primaryColor: p.brandOrange,

      appBarTheme: AppBarTheme(
        backgroundColor: p.surface2,
        foregroundColor: p.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        iconTheme: IconThemeData(color: p.textPrimary),
        titleTextStyle: AppTextStyles.h3(p),
        surfaceTintColor: Colors.transparent,
      ),

      cardTheme: CardThemeData(
        color: p.surface2,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: p.border, width: 0.5),
        ),
      ),

      dividerTheme: DividerThemeData(
        color: p.border,
        thickness: 0.5,
        space: 0.5,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.surface1,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        hintStyle: TextStyle(color: p.textMuted, fontSize: 14),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: p.border, width: 0.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: p.border, width: 0.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: p.brandOrange, width: 1.2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: p.brandRed, width: 1),
        ),
        errorStyle: TextStyle(fontSize: 12),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: p.brandOrange,
          foregroundColor: const Color(0xFF1E293B),
          elevation: 0,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: AppTextStyles.button(p),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.textSecondary,
          side: BorderSide(color: p.borderStrong, width: 2),
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: p.brandOrange),
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: p.surface2,
        selectedItemColor: p.brandOrange,
        unselectedItemColor: p.textMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: p.surface1,
        labelStyle: TextStyle(color: p.textSecondary, fontSize: 12),
        side: BorderSide(color: p.border, width: 0.5),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        shape: const StadiumBorder(),
      ),

      iconTheme: IconThemeData(color: p.textSecondary),

      textTheme: TextTheme(
        displayLarge: AppTextStyles.h1(p),
        headlineMedium: AppTextStyles.h2(p),
        headlineSmall: AppTextStyles.h1(p),
        titleLarge: AppTextStyles.h3(p),
        titleMedium: AppTextStyles.h3(p),
        titleSmall: AppTextStyles.label(p),
        bodyLarge: AppTextStyles.bodyLarge(p),
        bodyMedium: AppTextStyles.body(p),
        bodySmall: AppTextStyles.bodySmall(p),
        labelLarge: AppTextStyles.button(p),
        labelMedium: AppTextStyles.label(p),
        labelSmall: AppTextStyles.caption(p),
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.surface2,
        contentTextStyle: AppTextStyles.body(
          p,
        ).copyWith(color: p.textPrimary, fontSize: 14),
        actionTextColor: p.brandOrange,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 2,
      ),

      extensions: <ThemeExtension<dynamic>>[p],
    );
  }
}
