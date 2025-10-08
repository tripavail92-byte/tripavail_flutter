import 'package:flutter/material.dart';
import 'design_tokens.dart';

// Light Theme
final ColorScheme lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: TAColors.rose600, // Rose 600
  onPrimary: Colors.white,
  primaryContainer: TAColors.rose100,
  onPrimaryContainer: TAColors.rose900,
  secondary: TAColors.rose500, // Rose 500
  onSecondary: Colors.white,
  secondaryContainer: TAColors.rose100,
  onSecondaryContainer: TAColors.rose900,
  tertiary: TAColors.info, // Use info as tertiary accent
  onTertiary: Colors.white,
  tertiaryContainer: TAColors.infoLight,
  onTertiaryContainer: TAColors.infoDark,
  error: TAColors.destructive, // Red 500
  onError: Colors.white,
  errorContainer: TAColors.destructiveLight,
  onErrorContainer: TAColors.destructiveDark,
  // background/onBackground deprecated -> use surface/onSurface
  surface: TAColors.backgroundLight,
  onSurface: TAColors.textPrimaryLight,
  surfaceContainerHighest: TAColors.backgroundSecondaryLight,
  onSurfaceVariant: TAColors.textSecondaryLight,
  outline: TAColors.borderLight,
  outlineVariant: TAColors.borderSubtleLight,
  shadow: Colors.black.withValues(alpha: 0.12),
  scrim: Colors.black.withValues(alpha: 0.5),
  inverseSurface: TAColors.backgroundSecondaryDark,
  onInverseSurface: TAColors.textPrimaryDark,
  inversePrimary: TAColors.rose400, // Dark mode primary
);

// Dark Theme
final ColorScheme darkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: TAColors.rose400, // Rose 400
  onPrimary: Colors.white,
  primaryContainer: TAColors.rose700,
  onPrimaryContainer: Colors.white,
  secondary: const Color(0xFFF472B6), // Rose 300-ish
  onSecondary: Colors.black,
  secondaryContainer: TAColors.rose700,
  onSecondaryContainer: Colors.white,
  tertiary: TAColors.infoDark,
  onTertiary: Colors.white,
  tertiaryContainer: TAColors.info,
  onTertiaryContainer: Colors.white,
  error: TAColors.destructiveDark,
  onError: Colors.white,
  errorContainer: TAColors.destructive,
  onErrorContainer: Colors.white,
  surface: TAColors.backgroundDark,
  onSurface: TAColors.textPrimaryDark,
  surfaceContainerHighest: TAColors.backgroundTertiaryDark,
  onSurfaceVariant: TAColors.textMutedDark,
  outline: TAColors.borderDark,
  outlineVariant: TAColors.borderSubtleDark,
  shadow: Colors.black.withValues(alpha: 0.8),
  scrim: Colors.black.withValues(alpha: 0.7),
  inverseSurface: TAColors.backgroundLight,
  onInverseSurface: TAColors.textPrimaryLight,
  inversePrimary: TAColors.rose600, // Light mode primary
);
