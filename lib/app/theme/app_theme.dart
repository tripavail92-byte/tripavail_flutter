import 'package:flutter/material.dart';
import 'color_schemes.dart';
import 'text_themes.dart';
import 'design_tokens.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
        colorScheme: lightColorScheme,
        useMaterial3: true,
        textTheme: buildTextTheme(),
        // Example component theming using tokens (can expand as needed):
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: TAColors.inputBgLight,
          border: OutlineInputBorder(borderSide: BorderSide(color: TAColors.borderLight)),
          enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: TAColors.borderLight)),
          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: TAColors.rose600)),
        ),
        navigationBarTheme: NavigationBarThemeData(
          indicatorColor: TAColors.rose600.withValues(alpha: 0.15),
          backgroundColor: lightColorScheme.surface.withValues(alpha: 0.75),
          surfaceTintColor: Colors.transparent,
          elevation: 8,
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return IconThemeData(color: selected ? lightColorScheme.primary : lightColorScheme.onSurfaceVariant);
          }),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              color: selected ? lightColorScheme.primary : lightColorScheme.onSurfaceVariant,
            );
          }),
        ),
      );

  static ThemeData get dark => ThemeData(
        colorScheme: darkColorScheme,
        useMaterial3: true,
        textTheme: buildTextTheme(brightness: Brightness.dark),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: TAColors.inputBgDark,
          border: OutlineInputBorder(borderSide: BorderSide(color: TAColors.borderDark)),
          enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: TAColors.borderDark)),
          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: TAColors.rose400)),
        ),
        navigationBarTheme: NavigationBarThemeData(
          indicatorColor: TAColors.rose400.withValues(alpha: 0.20),
          backgroundColor: darkColorScheme.surface.withValues(alpha: 0.65),
          surfaceTintColor: Colors.transparent,
          elevation: 10,
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return IconThemeData(color: selected ? darkColorScheme.primary : darkColorScheme.onSurfaceVariant);
          }),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              color: selected ? darkColorScheme.primary : darkColorScheme.onSurfaceVariant,
            );
          }),
        ),
      );
}
