import 'package:flutter/material.dart';

import '../app_theme/app_colors.dart';
import 'app_text_sizes.dart';

class AppTextStyles {
  AppTextStyles._();
  static const String fontFamily = 'Almarai';
  static const String quranFamily = 'AmiriQuran';

  static const TextStyle blackColor32Bold = TextStyle(
    color: AppColors.blackColor,
    fontSize: AppTextSizes.s32,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle blackColor16Regular = TextStyle(
    color: AppColors.blackColor,
    fontSize: AppTextSizes.s16,
    fontWeight: FontWeight.normal,
  );
  static const TextStyle brownColor14Regular = TextStyle(
    color: AppColors.primaryColor2,
    fontSize: AppTextSizes.s14,
    fontWeight: FontWeight.normal,
  );
  static const TextStyle brownColor12Regular = TextStyle(
    color: AppColors.primaryColor2,
    fontSize: AppTextSizes.s12,
    fontWeight: FontWeight.normal,
  );
  static const TextStyle brownColor12bold = TextStyle(
    color: AppColors.primaryColor2,
    fontSize: AppTextSizes.s12,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle brownColor32bold = TextStyle(
    color: AppColors.primaryColor2,
    fontSize: AppTextSizes.s32,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle lightBrown9CColor24Regular = TextStyle(
    color: AppColors.lightBrown9CColor,
    fontSize: AppTextSizes.s24,
    fontWeight: FontWeight.normal,
    fontFamily: quranFamily,
  );
  static const TextStyle lightBrown9CColor8Regular = TextStyle(
    color: AppColors.lightBrown9CColor,
    fontSize: AppTextSizes.s8,
    fontWeight: FontWeight.normal,
  );
  static const TextStyle brownColor20Bold = TextStyle(
    color: AppColors.primaryColor2,
    fontSize: AppTextSizes.s20,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle primaryColor16Regular = TextStyle(
    color: AppColors.primaryColor,
    fontSize: AppTextSizes.s16,
    fontWeight: FontWeight.normal,
  );
  static const TextStyle whiteColor16Regular = TextStyle(
    color: AppColors.whiteColor,
    fontSize: AppTextSizes.s16,
    fontWeight: FontWeight.normal,
  );
}
