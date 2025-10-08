import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    // lazy-init from prefs; default light
    _restore();
    return ThemeMode.light;
  }

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString('themeMode');
    if (value == 'dark') state = ThemeMode.dark;
    if (value == 'light') state = ThemeMode.light;
    if (value == 'system') state = ThemeMode.system;
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    final map = {
      ThemeMode.dark: 'dark',
      ThemeMode.light: 'light',
      ThemeMode.system: 'system',
    };
    await prefs.setString('themeMode', map[state] ?? 'light');
  }

  void toggle() {
    state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    _persist();
  }

  void set(ThemeMode mode) {
    state = mode;
    _persist();
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);
