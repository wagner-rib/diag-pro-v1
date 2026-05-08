import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFF0C0E12);
  static const surface = Color(0xFF0C0E12);
  static const surfaceContainerLowest = Color(0xFF000000);
  static const surfaceContainerLow = Color(0xFF111318);
  static const surfaceContainer = Color(0xFF171A20);
  static const surfaceContainerHigh = Color(0xFF1C2026);
  static const surfaceContainerHighest = Color(0xFF22262E);
  static const onSurface = Color(0xFFE2E5F0);
  static const onSurfaceVariant = Color(0xFFA8ABB5);
  static const outline = Color(0xFF72757F);
  static const outlineVariant = Color(0xFF444851);
  static const primary = Color(0xFFB6C6ED);
  static const onPrimary = Color(0xFF304060);
  static const primaryContainer = Color(0xFF425273);
  static const onPrimaryContainer = Color(0xFFD9E3FF);
  static const secondary = Color(0xFFBEC6DD);
  static const onSecondary = Color(0xFF384052);
  static const secondaryContainer = Color(0xFF333B4D);
  static const onSecondaryContainer = Color(0xFFB7BFD5);
  static const tertiary = Color(0xFFEFDFFF);
  static const onTertiary = Color(0xFF5C4C74);
  static const tertiaryContainer = Color(0xFFE4CEFF);
  static const onTertiaryContainer = Color(0xFF54436B);
  static const error = Color(0xFFFA746F);
  static const onError = Color(0xFF490006);
  static const errorContainer = Color(0xFF871F21);
  static const onErrorContainer = Color(0xFFFF9993);
  static const tertiaryFixedDim = Color(0xFFD6C1F0);

  // Semantic orange accent (from diagnostic_report screen)
  static const warningOrange = Color(0xFFEF6719);
}

class AppTextStyles {
  static TextStyle headlineLg(BuildContext context) => GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 34 / 28,
        letterSpacing: -0.02 * 28,
        color: AppColors.onSurface,
      );

  static TextStyle headlineMd(BuildContext context) => GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 26 / 20,
        letterSpacing: -0.01 * 20,
        color: AppColors.onSurface,
      );

  static TextStyle bodyBase(BuildContext context) => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 24 / 16,
        color: AppColors.onSurface,
      );

  static TextStyle dataDisplay(BuildContext context) => GoogleFonts.jetBrainsMono(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        height: 22 / 18,
        letterSpacing: 0.02 * 18,
        color: AppColors.onSurface,
      );

  static TextStyle dataLabel(BuildContext context) => GoogleFonts.jetBrainsMono(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 16 / 12,
        letterSpacing: 0.05 * 12,
        color: AppColors.onSurface,
      );

  static TextStyle buttonText(BuildContext context) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 20 / 14,
        letterSpacing: 0.02 * 14,
      );
}

ThemeData buildAppTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      surface: AppColors.surface,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryContainer,
      onPrimaryContainer: AppColors.onPrimaryContainer,
      secondary: AppColors.secondary,
      onSecondary: AppColors.onSecondary,
      secondaryContainer: AppColors.secondaryContainer,
      onSecondaryContainer: AppColors.onSecondaryContainer,
      tertiary: AppColors.tertiary,
      onTertiary: AppColors.onTertiary,
      error: AppColors.error,
      onError: AppColors.onError,
      onSurface: AppColors.onSurface,
    ),
    useMaterial3: true,
    fontFamily: GoogleFonts.inter().fontFamily,
  );
}
