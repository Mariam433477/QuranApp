import 'package:flutter/material.dart';
import 'package:project/core/resources/app_text_styles.dart';
import 'package:project/core/utils/extensions.dart';

import '../../../../../core/app_theme/app_colors.dart';

class CustomOutlinedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CustomOutlinedButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.transparent,
          foregroundColor: AppColors.blackColor,
          side: const BorderSide(color: AppColors.blackColor, width: 1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0, // remove shadow
        ),
        child: Text(
          text,
          style: AppTextStyles.blackColor16Regular.copyWith(
            color: context.theme.textTheme.bodyLarge?.color,
          ),
        ),
      ),
    );
  }
}
