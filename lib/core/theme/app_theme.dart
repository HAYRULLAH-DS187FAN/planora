import 'package:flutter/material.dart';

class AppTheme {
  static const ink = Color(0xFF182230);
  static const blue = Color(0xFF3E63DD);
  static ThemeData light() => ThemeData(
      useMaterial3: true,
      colorScheme:
          ColorScheme.fromSeed(seedColor: blue, brightness: Brightness.light),
      scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      fontFamily: 'sans');
  static ThemeData dark() => ThemeData(
      useMaterial3: true,
      colorScheme:
          ColorScheme.fromSeed(seedColor: blue, brightness: Brightness.dark),
      fontFamily: 'sans');
}
