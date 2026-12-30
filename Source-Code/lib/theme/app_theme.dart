import 'package:flutter/material.dart';

/// Shared theme tokens and Material 3 theme definition for SurveyorSight.
class AppTheme {
  AppTheme._();

  static const Color primaryColor = Color(0xFF0F4C5C);
  static const Color primaryDark = Color(0xFF09323D);
  static const Color secondaryColor = Color(0xFFE36414);
  static const Color surfaceBackground = Color(0xFFF3F6F7);
  static const Color textPrimary = Color(0xFF182830);
  static const Color textSecondary = Color(0xFF526670);
  static const Color borderColor = Color(0xFFD6E0E4);

  static ThemeData get lightTheme {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: primaryColor,
      primary: primaryColor,
      secondary: secondaryColor,
      surface: Colors.white,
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
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: secondaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
