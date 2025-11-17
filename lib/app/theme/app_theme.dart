import 'package:flutter/material.dart';

class AppTheme {
  static const Color brownDark = Color(0xFF4B2E05);
  static const Color cream = Color(0xFFF5E6CA);
  static const Color amberAccent = Color(0xFFD4A373);

  static final ThemeData lightTheme = ThemeData(
    primaryColor: brownDark,
    scaffoldBackgroundColor: cream,
    colorScheme: ColorScheme.fromSwatch().copyWith(secondary: amberAccent),
    appBarTheme: const AppBarTheme(
      backgroundColor: brownDark,
      foregroundColor: Colors.white,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: amberAccent,
      unselectedItemColor: Colors.brown,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: brownDark,
    scaffoldBackgroundColor: brownDark,
    colorScheme: ColorScheme.dark(
      primary: brownDark,
      secondary: amberAccent,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: brownDark,
      foregroundColor: Colors.white,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF2C1A06),
      selectedItemColor: amberAccent,
      unselectedItemColor: Colors.white70,
    ),
  );
}
