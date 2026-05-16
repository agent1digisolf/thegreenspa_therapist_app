import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typography scale from DESIGN.md.
/// - Fraunces serif for hero / display tier
/// - Plus Jakarta Sans for UI body / labels
/// - JetBrains Mono for the live session timer (tabular digits)
abstract final class AppTextStyles {
  // Display — Fraunces serif, hero moments only
  static TextStyle displayLg = GoogleFonts.fraunces(
    fontSize: 96,
    fontWeight: FontWeight.w600,
    height: 100 / 96,
    letterSpacing: -96 * 0.03,
    color: AppColors.onSurface,
  );
  static TextStyle displayMd = GoogleFonts.fraunces(
    fontSize: 64,
    fontWeight: FontWeight.w600,
    height: 72 / 64,
    letterSpacing: -64 * 0.02,
    color: AppColors.onSurface,
  );
  static TextStyle displaySm = GoogleFonts.fraunces(
    fontSize: 44,
    fontWeight: FontWeight.w500,
    height: 52 / 44,
    letterSpacing: -44 * 0.015,
    color: AppColors.onSurface,
  );

  // Headline — Plus Jakarta Sans, screen titles
  static TextStyle headlineLg = GoogleFonts.plusJakartaSans(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 40 / 32,
    letterSpacing: -32 * 0.01,
    color: AppColors.onSurface,
  );
  static TextStyle headlineMd = GoogleFonts.plusJakartaSans(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 32 / 24,
    color: AppColors.onSurface,
  );
  static TextStyle headlineSm = GoogleFonts.plusJakartaSans(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 28 / 20,
    color: AppColors.onSurface,
  );

  // Title — Plus Jakarta Sans
  static TextStyle titleLg = GoogleFonts.plusJakartaSans(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 26 / 18,
    color: AppColors.onSurface,
  );
  static TextStyle titleMd = GoogleFonts.plusJakartaSans(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 24 / 16,
    color: AppColors.onSurface,
  );

  // Body — Plus Jakarta Sans, generous line-height for tablet viewing
  static TextStyle bodyLg = GoogleFonts.plusJakartaSans(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    height: 28 / 18,
    color: AppColors.onSurface,
  );
  static TextStyle bodyMd = GoogleFonts.plusJakartaSans(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
    color: AppColors.onSurface,
  );
  static TextStyle bodySm = GoogleFonts.plusJakartaSans(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: AppColors.onSurface,
  );

  // Label — Plus Jakarta Sans, button + chip + uppercase metadata
  static TextStyle labelLg = GoogleFonts.plusJakartaSans(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 20 / 16,
    letterSpacing: 16 * 0.01,
    color: AppColors.onSurface,
  );
  static TextStyle labelMd = GoogleFonts.plusJakartaSans(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 20 / 14,
    letterSpacing: 14 * 0.02,
    color: AppColors.onSurface,
  );
  static TextStyle labelSm = GoogleFonts.plusJakartaSans(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    letterSpacing: 12 * 0.06,
    color: AppColors.onSurface,
  );

  // Mono timer — the hero element of the live session screen
  static TextStyle monoTimer = GoogleFonts.jetBrainsMono(
    fontSize: 120,
    fontWeight: FontWeight.w500,
    height: 124 / 120,
    letterSpacing: -120 * 0.02,
    fontFeatures: const [FontFeature.tabularFigures()],
    color: AppColors.onSurface,
  );

  /// Material 3 [TextTheme] used by ThemeData. Maps the Material scale to
  /// our DESIGN.md tokens — Fraunces for display, Plus Jakarta Sans for the
  /// rest.
  static TextTheme get textTheme => TextTheme(
        displayLarge: displayLg,
        displayMedium: displayMd,
        displaySmall: displaySm,
        headlineLarge: headlineLg,
        headlineMedium: headlineMd,
        headlineSmall: headlineSm,
        titleLarge: titleLg,
        titleMedium: titleMd,
        titleSmall: titleLg.copyWith(fontSize: 14),
        bodyLarge: bodyLg,
        bodyMedium: bodyMd,
        bodySmall: bodySm,
        labelLarge: labelLg,
        labelMedium: labelMd,
        labelSmall: labelSm,
      );
}
