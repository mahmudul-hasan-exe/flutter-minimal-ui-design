import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Minimal Light Palette
  static const Color lightBg = Color(0xFFFAFAFA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSubtle = Color(0xFFF3F4F6);
  static const Color lightBorder = Color(0xFFE5E7EB);
  static const Color lightInk = Color(0xFF111827);
  static const Color lightMuted = Color(0xFF6B7280);

  // Minimal Dark Palette
  static const Color darkBg = Color(0xFF0F1115);
  static const Color darkSurface = Color(0xFF171A21);
  static const Color darkSubtle = Color(0xFF212630);
  static const Color darkBorder = Color(0xFF282E3A);
  static const Color darkInk = Color(0xFFF9FAFB);
  static const Color darkMuted = Color(0xFF9CA3AF);

  static const Color cautionText = Color(0xFFE11D48);
}

class AppTheme {
  static ThemeData build({
    required bool isDark,
    required bool isBangla,
  }) {
    final brightness = isDark ? Brightness.dark : Brightness.light;
    final bg = isDark ? AppColors.darkBg : AppColors.lightBg;
    final surface = isDark ? AppColors.darkSurface : AppColors.lightSurface;
    final subtle = isDark ? AppColors.darkSubtle : AppColors.lightSubtle;
    final border = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final ink = isDark ? AppColors.darkInk : AppColors.lightInk;
    final onPrimary = isDark ? AppColors.darkBg : Colors.white;
    final muted = isDark ? AppColors.darkMuted : AppColors.lightMuted;

    final scheme = ColorScheme(
      brightness: brightness,
      primary: ink,
      onPrimary: onPrimary,
      secondary: ink,
      onSecondary: onPrimary,
      error: AppColors.cautionText,
      onError: Colors.white,
      surface: surface,
      onSurface: ink,
      surfaceContainerHighest: subtle,
      outline: border,
    );

    final baseTheme = ThemeData(brightness: brightness, useMaterial3: true);

    // Pre-register weights for Hind Siliguri & Plus Jakarta Sans
    final hindRegular = GoogleFonts.hindSiliguri(fontWeight: FontWeight.w400);
    GoogleFonts.hindSiliguri(fontWeight: FontWeight.w500);
    GoogleFonts.hindSiliguri(fontWeight: FontWeight.w600);
    GoogleFonts.hindSiliguri(fontWeight: FontWeight.w700);

    final englishRegular =
        GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w400);
    GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w500);
    GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600);
    GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700);

    final hindFamily = hindRegular.fontFamily;
    final englishFamily = englishRegular.fontFamily;
    final fallback = hindFamily != null ? <String>[hindFamily] : null;

    TextStyle styleOf(TextStyle? s) {
      final resolved = isBangla
          ? GoogleFonts.hindSiliguri(textStyle: s)
          : GoogleFonts.plusJakartaSans(textStyle: s);
      return resolved.copyWith(
        color: ink,
        fontFamilyFallback: fallback,
      );
    }

    final b = baseTheme.textTheme;
    final textTheme = TextTheme(
      displayLarge: styleOf(b.displayLarge),
      displayMedium: styleOf(b.displayMedium),
      displaySmall: styleOf(b.displaySmall),
      headlineLarge: styleOf(b.headlineLarge),
      headlineMedium: styleOf(b.headlineMedium),
      headlineSmall: styleOf(b.headlineSmall),
      titleLarge: styleOf(b.titleLarge),
      titleMedium: styleOf(b.titleMedium),
      titleSmall: styleOf(b.titleSmall),
      bodyLarge: styleOf(b.bodyLarge),
      bodyMedium: styleOf(b.bodyMedium),
      bodySmall: styleOf(b.bodySmall),
      labelLarge: styleOf(b.labelLarge),
      labelMedium: styleOf(b.labelMedium),
      labelSmall: styleOf(b.labelSmall),
    );

    final activeFontFamily = isBangla ? hindFamily : englishFamily;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: activeFontFamily,
      fontFamilyFallback: fallback,
      textTheme: textTheme,
      scaffoldBackgroundColor: bg,
      dividerColor: border,
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: isBangla
            ? GoogleFonts.hindSiliguri(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: ink,
              )
            : GoogleFonts.plusJakartaSans(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.4,
                color: ink,
              ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: border, width: 1),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: ink,
          foregroundColor: onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: isBangla
              ? GoogleFonts.hindSiliguri(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                )
              : GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ink,
          side: BorderSide(color: border),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: isBangla
              ? GoogleFonts.hindSiliguri(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                )
              : GoogleFonts.plusJakartaSans(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 64,
        backgroundColor: surface,
        elevation: 0,
        indicatorColor: subtle,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return isBangla
              ? GoogleFonts.hindSiliguri(
                  fontSize: 12.5,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: selected ? ink : muted,
                )
              : GoogleFonts.plusJakartaSans(
                  fontSize: 11.5,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: selected ? ink : muted,
                );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? ink : muted,
            size: 21,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: subtle,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: ink, width: 1.2),
        ),
      ),
    );
  }
}
