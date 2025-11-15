import 'package:flutter/material.dart';
import 'package:project/core/constants/page_data.dart';
import 'package:project/core/app_theme/app_colors.dart';

class IndicatorPage extends StatelessWidget {
  const IndicatorPage({super.key, required this.pageIndex});
  final int pageIndex;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        PageData.pagesData.length,
        (index) => AnimatedContainer(
          margin: EdgeInsets.only(right: 5),
          width: pageIndex == index ? 30 : 10,
          height: 8,
          duration: Duration(seconds: 1),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: pageIndex == index
                ? AppColors.primaryColor2
                : AppColors.lightBrownColor,
          ),
        ),
      ),
    );
  }
}
