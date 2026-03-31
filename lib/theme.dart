import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryTeal = Color(0xFF006064);
  static const Color secondaryBlue = Color(0xFFB3CEE5);
  static const Color backgroundLight = Color(0xFFF7F9FA);
  static const Color textDark = Color(0xFF2D3132);

  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    primaryColor: primaryTeal,
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: primaryTeal),
    ),
  );
}