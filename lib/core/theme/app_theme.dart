import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const bg = Color(0xFF0A0A0F);
  static const card = Color(0xFF1A1A25);
  static const cardHover = Color(0xFF222233);
  static const accent = Color(0xFF6C5CE7);
  static const accentLight = Color(0xFFA29BFE);
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFF8888AA);
  static const textMuted = Color(0xFF555577);
  static const success = Color(0xFF00D2D3);
  static const border = Color(0xFF2A2A3A);
  static const proBadge = Color(0xFFFFD93D);
  static const proBadgeBg = Color(0x26FFD93D);
}

class AppTheme {
  AppTheme._();

  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      secondary: AppColors.accentLight,
      surface: AppColors.card,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.bg,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
      iconTheme: IconThemeData(color: AppColors.accentLight),
    ),
    dividerColor: AppColors.border,
    fontFamily: 'Inter',
  );
}
