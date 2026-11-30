import 'package:flutter/material.dart';

class AppColors {
  static const maroon = Color(0xFF800000);
  static const maroonTint = Color(0xFFF4E4E6);
  // Aliases kept so existing widget references inherit the maroon primary palette
  static const red = maroon;
  static const redTint = maroonTint;
  static const black = Color(0xFF111111);
  static const white = Colors.white;
  static const background = Color(0xFFF2F2F7);
  static const secondaryText = Color(0xFF8E8E93);
  static const separator = Color(0xFFE5E5EA);
}

class AppTheme {
  static const cardShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(16)),
  );

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.maroon,
      primary: AppColors.maroon,
    ),
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.black,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppColors.black,
        fontSize: 17,
        fontWeight: FontWeight.w600,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.maroon,
      foregroundColor: AppColors.white,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.white,
      elevation: 0,
      indicatorColor: AppColors.maroonTint,
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
      ),
    ),
  );
}
