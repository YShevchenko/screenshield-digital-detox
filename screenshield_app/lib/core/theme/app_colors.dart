import 'package:flutter/material.dart';

/// Colors extracted from the Stitch design system (Obsidian theme).
/// Material 3 dark color scheme with ember/orange accent.
class AppColors {
  AppColors._();

  // Core palette
  static const Color background = Color(0xFF131313);
  static const Color surface = Color(0xFF131313);
  static const Color surfaceDim = Color(0xFF131313);
  static const Color surfaceBright = Color(0xFF393939);
  static const Color surfaceContainerLowest = Color(0xFF0E0E0E);
  static const Color surfaceContainerLow = Color(0xFF1C1B1B);
  static const Color surfaceContainer = Color(0xFF201F1F);
  static const Color surfaceContainerHigh = Color(0xFF2A2A2A);
  static const Color surfaceContainerHighest = Color(0xFF353534);
  static const Color surfaceVariant = Color(0xFF353534);

  // Primary (Ember/Orange)
  static const Color primary = Color(0xFFFFB5A0);
  static const Color primaryContainer = Color(0xFFFF5722);
  static const Color primaryFixed = Color(0xFFFFDBD1);
  static const Color primaryFixedDim = Color(0xFFFFB5A0);
  static const Color onPrimary = Color(0xFF5F1500);
  static const Color onPrimaryContainer = Color(0xFF541200);
  static const Color onPrimaryFixed = Color(0xFF3B0900);
  static const Color inversePrimary = Color(0xFFB02F00);

  // Secondary
  static const Color secondary = Color(0xFFFFB5A0);
  static const Color secondaryContainer = Color(0xFF7F2A10);
  static const Color secondaryFixed = Color(0xFFFFDBD1);
  static const Color onSecondary = Color(0xFF5F1500);
  static const Color onSecondaryContainer = Color(0xFFFF9B7E);

  // Tertiary (Blue accent)
  static const Color tertiary = Color(0xFF86CFFF);
  static const Color tertiaryContainer = Color(0xFF019AD8);
  static const Color onTertiary = Color(0xFF00344C);
  static const Color onTertiaryContainer = Color(0xFF002D43);

  // Neutral / On-surface
  static const Color onSurface = Color(0xFFE5E2E1);
  static const Color onSurfaceVariant = Color(0xFFE4BEB4);
  static const Color onBackground = Color(0xFFE5E2E1);
  static const Color inverseSurface = Color(0xFFE5E2E1);
  static const Color inverseOnSurface = Color(0xFF313030);

  // Outline
  static const Color outline = Color(0xFFAB8980);
  static const Color outlineVariant = Color(0xFF5B4039);

  // Error
  static const Color error = Color(0xFFFFB4AB);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color onError = Color(0xFF690005);
  static const Color onErrorContainer = Color(0xFFFFDAD6);

  // Surface tint
  static const Color surfaceTint = Color(0xFFFFB5A0);

  // Gradient (Ember gradient from designs)
  static const LinearGradient emberGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF5722), Color(0xFF7F2A10)],
  );

  // Shadow
  static const Color emberShadow = Color(0x26862200);
}
