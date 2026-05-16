import 'package:flutter/material.dart';

/// The Green Spa Therapist palette — sourced from DESIGN.md
/// (refresh visual, light mode only, tablet-first).
abstract final class AppColors {
  // Surface stack — warm cream
  static const Color surface = Color(0xFFF8F7F2);
  static const Color surfaceDim = Color(0xFFD7D7D1);
  static const Color surfaceBright = Color(0xFFFFFFFF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF2F1EB);
  static const Color surfaceContainer = Color(0xFFECEBE4);
  static const Color surfaceContainerHigh = Color(0xFFE6E5DE);
  static const Color surfaceContainerHighest = Color(0xFFE0DFD8);
  static const Color onSurface = Color(0xFF1A1C1A);
  static const Color onSurfaceVariant = Color(0xFF44483F);
  static const Color outline = Color(0xFF757871);
  static const Color outlineVariant = Color(0xFFC4C8BC);

  // Inverse (dark surfaces for snackbar, etc.)
  static const Color inverseSurface = Color(0xFF2F312D);
  static const Color inverseOnSurface = Color(0xFFF0F1EB);
  static const Color inversePrimary = Color(0xFFA4D4B5);

  // Primary — sage
  static const Color primary = Color(0xFF3F6B53);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFC0EAD3);
  static const Color onPrimaryContainer = Color(0xFF002112);
  static const Color primaryFixedVariant = Color(0xFF265C40);

  // Secondary — warm copper
  static const Color secondary = Color(0xFF7B5E3F);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFFFDDB3);
  static const Color onSecondaryContainer = Color(0xFF2A1700);

  // Tertiary — muted teal
  static const Color tertiary = Color(0xFF406B6F);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFBCEBEF);
  static const Color onTertiaryContainer = Color(0xFF001F23);

  // Error
  static const Color error = Color(0xFFB3261E);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF410002);

  // Warning (paused timer / unpaired)
  static const Color warning = Color(0xFFA8741B);
  static const Color onWarning = Color(0xFFFFFFFF);
  static const Color warningContainer = Color(0xFFFFE0B0);
  static const Color onWarningContainer = Color(0xFF2A1700);

  // Success
  static const Color success = Color(0xFF2E7D4F);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFB8E6C5);
  static const Color onSuccessContainer = Color(0xFF002112);

  // Body-zone semantics (BodyPreference)
  static const Color zoneFocus = Color(0xFF3A9E68);
  static const Color zoneFocusTint = Color(0xFFE4F5EC);
  static const Color zoneAvoid = Color(0xFFCC3D37);
  static const Color zoneAvoidTint = Color(0xFFFAEBEA);

  static const Color background = Color(0xFFF8F7F2);
  static const Color onBackground = Color(0xFF1A1C1A);

  /// Material 3 [ColorScheme] derived from the palette above.
  static const ColorScheme lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: onPrimary,
    primaryContainer: primaryContainer,
    onPrimaryContainer: onPrimaryContainer,
    secondary: secondary,
    onSecondary: onSecondary,
    secondaryContainer: secondaryContainer,
    onSecondaryContainer: onSecondaryContainer,
    tertiary: tertiary,
    onTertiary: onTertiary,
    tertiaryContainer: tertiaryContainer,
    onTertiaryContainer: onTertiaryContainer,
    error: error,
    onError: onError,
    errorContainer: errorContainer,
    onErrorContainer: onErrorContainer,
    surface: surface,
    onSurface: onSurface,
    surfaceContainerLowest: surfaceContainerLowest,
    surfaceContainerLow: surfaceContainerLow,
    surfaceContainer: surfaceContainer,
    surfaceContainerHigh: surfaceContainerHigh,
    surfaceContainerHighest: surfaceContainerHighest,
    onSurfaceVariant: onSurfaceVariant,
    outline: outline,
    outlineVariant: outlineVariant,
    inverseSurface: inverseSurface,
    onInverseSurface: inverseOnSurface,
    inversePrimary: inversePrimary,
  );
}
