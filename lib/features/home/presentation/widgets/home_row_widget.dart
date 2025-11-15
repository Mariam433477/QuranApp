import 'package:flutter/material.dart';
import 'package:project/core/utils/extensions.dart';

import '../../../../core/resources/app_text_styles.dart';

class HomeRowWidget extends StatelessWidget {
  const HomeRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "الآيات اليومية",
          style: AppTextStyles.blackColor16Regular.copyWith(
            color: theme.textTheme.bodyLarge?.color,
          ),
        ),
        Text(
          "سورة الفاتحة",
          style: AppTextStyles.brownColor14Regular.copyWith(
            color: theme.textTheme.bodyLarge?.color,
          ),
        ),
      ],
    );
  }
}
