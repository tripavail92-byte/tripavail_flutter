import 'package:flutter/material.dart';

TextTheme buildTextTheme({Brightness brightness = Brightness.light}) {
  final base = (brightness == Brightness.dark)
      ? ThemeData(brightness: Brightness.dark).textTheme
      : ThemeData(brightness: Brightness.light).textTheme;
  return base.copyWith(
    titleLarge: base.titleLarge?.copyWith(fontWeight: FontWeight.w600),
    bodyMedium: base.bodyMedium?.copyWith(height: 1.3),
  );
}
