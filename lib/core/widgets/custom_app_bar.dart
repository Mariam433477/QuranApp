import 'package:flutter/material.dart';
import 'package:project/core/resources/app_text_styles.dart';
import 'package:project/core/utils/extensions.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool isCenter;
  const CustomAppBar({super.key, required this.title, this.isCenter = true});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: AppTextStyles.blackColor16Regular.copyWith(
          color: context.theme.textTheme.bodyLarge?.color,
        ),
      ),
      iconTheme: IconThemeData(color: context.theme.textTheme.bodyLarge?.color),
      centerTitle: isCenter,
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(50);
}
