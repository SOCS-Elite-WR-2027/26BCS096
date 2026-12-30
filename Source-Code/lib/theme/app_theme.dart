import 'package:flutter/material.dart';

/// Shared theme tokens and Material 3 theme definition for SurveyorSight.
class AppTheme {
  AppTheme._();

  static const Color primaryColor = Color(0xFF0F4C5C);
  static const Color secondaryColor = Color(0xFFE36414);
  static const Color surfaceBackground = Color(0xFFF5F7F8);

  static ThemeData get lightTheme {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: primaryColor,
      primary: primaryColor,
      secondary: secondaryColor,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: surfaceBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }
}
