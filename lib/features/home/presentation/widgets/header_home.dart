import 'package:flutter/material.dart';
import 'package:project/core/app_theme/app_colors.dart';
import 'package:project/core/resources/app_icons.dart';
import 'package:project/core/resources/app_text_styles.dart';
import 'package:project/core/utils/extensions.dart';

class HeaderHome extends StatelessWidget {
  const HeaderHome({super.key, this.onMenuTap});

  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: onMenuTap,
                child: Image.asset(
                  AppIcons.menu,
                  width: 24,
                  color: AppColors.lightBrownColor,
                ),
              ),
              const SizedBox(width: 20),
              Text(
                "القرآن الكريم",
                style: AppTextStyles.blackColor16Regular.copyWith(
                  color: context.theme.textTheme.bodyLarge?.color,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          Image.asset(
            AppIcons.search,
            width: 24,
            color: AppColors.lightBrownColor,
          ),
        ],
      ),
    );
  }
}
