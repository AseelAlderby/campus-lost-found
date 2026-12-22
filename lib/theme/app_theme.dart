
import 'package:flutter/material.dart';

class AppTheme {
  // App Colors
  static const Color navy = Color(0xFF1D3557);
  static const Color beige = Color(0xFFF5F0E8);
  static const Color white = Colors.white;
  static const Color sand = Color(0xFFC8A97E);
  static const Color secondaryText = Color(0xFF64748B);

  // Main App Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: beige,
      colorScheme: ColorScheme.fromSeed(
        seedColor: navy,
        primary: navy,
        surface: beige,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: beige,
        foregroundColor: navy,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: sand),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: navy, width: 2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: navy,
          foregroundColor: white,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
