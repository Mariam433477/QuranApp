import 'package:flutter/material.dart';
import 'package:project/core/app_theme/app_colors.dart';

class AppTheme {

  
  static ThemeData lightTheme() => ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightPColor,
    fontFamily: "Almarai",
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.lightPColor,
      elevation: 0,
    ),
    cardColor: AppColors.lightBrownColor,

    primaryColor: AppColors.primaryColor2,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primaryColor2,
      onPrimary: AppColors.lightBrownColor,
      secondary: AppColors.lightBrownColor,
      onSecondary: AppColors.primaryColor2,
      error: AppColors.error,
      onError: AppColors.error,
      surface: AppColors.lightPColor,
      onSurface: AppColors.blackColor,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(
        color: AppColors.blackColor,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(
        color: AppColors.blackColor,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      bodySmall: TextStyle(
        color: AppColors.blackColor,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        color: AppColors.blackColor,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: AppColors.blackColor,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      titleSmall: TextStyle(
        color: AppColors.blackColor,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      labelLarge: TextStyle(
        color: AppColors.blackColor,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: TextStyle(
        color: AppColors.blackColor,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      labelSmall: TextStyle(
        color: AppColors.blackColor,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    ),
  );

  static ThemeData darkTheme() => ThemeData(
    brightness: Brightness.dark,
    fontFamily: "Almarai",
    scaffoldBackgroundColor: AppColors.black16Color,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.black16Color,
      elevation: 0,
    ),
    cardColor: AppColors.darkBlackColor,
    
    primaryColor: AppColors.primaryColor2,
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.lightBrownColor,
      onPrimary: AppColors.primaryColor2,
      secondary: AppColors.lightBrownColor,
      onSecondary: AppColors.primaryColor2,
      error: AppColors.error,
      onError: AppColors.error,
      surface: AppColors.darkBlackColor,
      onSurface: AppColors.whiteColor,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(
        color: AppColors.whiteColor,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(
        color: AppColors.whiteColor,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      bodySmall: TextStyle(
        color: AppColors.whiteColor,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        color: AppColors.whiteColor,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: AppColors.whiteColor,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      titleSmall: TextStyle(
        color: AppColors.whiteColor,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      labelLarge: TextStyle(
        color: AppColors.whiteColor,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: TextStyle(
        color: AppColors.whiteColor,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
