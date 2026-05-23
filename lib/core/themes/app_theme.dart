import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF1A2B5F);
  static const Color accent = Color(0xFF2D4EDB);
  static const Color danger = Color(0xFFD93025);
  static const Color background = Color(0xFFF4F6FB);
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color priceColor = Color(0xFF2D4EDB);
  static const Color labelGrey = Color(0xFF8A94A6);
  static const Color textDark = Color(0xFF1A2B5F);

  static ThemeData get theme => ThemeData(
    scaffoldBackgroundColor: background,
    colorScheme: ColorScheme.fromSeed(seedColor: accent),
    appBarTheme: const AppBarTheme(
      backgroundColor: cardBg,
      foregroundColor: textDark,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: textDark,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primary,
      foregroundColor: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Color(0xFFF4F6FB),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: accent, width: 1.5),
      ),
    ),
  );
}
