import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTheme {
  static const Color surfaceDark = Color(0xFF1B1F26);   // AppBar background
  static const Color background  = Color(0xFFFAFAF8);   // Page background
  static const Color primary     = Color(0xFF2B5BE0);   // Buttons, spinner
  static const Color error       = Color(0xFFE63946);   // Error state
  static const Color success     = Color(0xFF2A9D5C);   // Loaded indicator
  static const Color muted       = Color(0xFF6C757D);   // Subtitles
  static const Color bookBg      = Color(0xFFFFFFFF);   // Book canvas

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.light(
      primary: primary,
      error: error,
      surface: background,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: surfaceDark,
      foregroundColor: Colors.white,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.light,
    ),
  );
}