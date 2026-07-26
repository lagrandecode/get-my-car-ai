import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Brand: asphalt slate + signal teal (vehicle / location, not purple gadget).
abstract final class AppColors {
  static const asphalt = Color(0xFF0F1419);
  static const slate = Color(0xFF1C2430);
  static const mist = Color(0xFFF3F5F7);
  static const cloud = Color(0xFFFFFFFF);
  static const signal = Color(0xFF0D9488);
  static const signalDark = Color(0xFF0F766E);
  static const amber = Color(0xFFD97706);
  static const danger = Color(0xFFDC2626);
  static const muted = Color(0xFF64748B);
  static const line = Color(0xFFE2E8F0);
}

abstract final class AppTheme {
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.light(
        primary: AppColors.signal,
        onPrimary: AppColors.cloud,
        secondary: AppColors.slate,
        onSecondary: AppColors.cloud,
        surface: AppColors.cloud,
        onSurface: AppColors.asphalt,
        error: AppColors.danger,
        outline: AppColors.line,
      ),
      scaffoldBackgroundColor: AppColors.mist,
    );

    final display = GoogleFonts.outfitTextTheme(base.textTheme);
    final body = GoogleFonts.dmSansTextTheme(base.textTheme);

    return base.copyWith(
      textTheme: body.copyWith(
        displayLarge: display.displayLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.asphalt,
          letterSpacing: -1.2,
        ),
        displayMedium: display.displayMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.asphalt,
          letterSpacing: -0.8,
        ),
        headlineLarge: display.headlineLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.asphalt,
          letterSpacing: -0.6,
        ),
        headlineMedium: display.headlineMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.asphalt,
        ),
        headlineSmall: display.headlineSmall?.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.asphalt,
        ),
        titleLarge: display.titleLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.asphalt,
        ),
        titleMedium: body.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.asphalt,
        ),
        bodyLarge: body.bodyLarge?.copyWith(color: AppColors.asphalt),
        bodyMedium: body.bodyMedium?.copyWith(color: AppColors.slate),
        bodySmall: body.bodySmall?.copyWith(color: AppColors.muted),
        labelLarge: body.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.asphalt,
        ),
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.mist,
        foregroundColor: AppColors.asphalt,
        titleTextStyle: display.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          fontSize: 20,
          color: AppColors.asphalt,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.cloud,
        indicatorColor: AppColors.signal.withValues(alpha: 0.14),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: GoogleFonts.dmSans().fontFamily,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? AppColors.signalDark : AppColors.muted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 22,
            color: selected ? AppColors.signalDark : AppColors.muted,
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.signal,
          foregroundColor: AppColors.cloud,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.line,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
