import 'package:flutter/material.dart';

import '../../../../core/constants/page_data.dart';
import '../../../../core/app_theme/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

class HomeHeaderWidget extends StatelessWidget {
  const HomeHeaderWidget({super.key, required this.pageIndex});

  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      width: double.infinity,
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.primaryColor.withValues(alpha: .9),
      ),
      child: Stack(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(PageData.pagesData[0].image, fit: BoxFit.cover),
          Positioned(
            top: 10,
            left: 50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text("الظهر", style: AppTextStyles.brownColor12Regular),
                Text.rich(
                  TextSpan(
                    text: "11:45", //
                    style: AppTextStyles.brownColor32bold,
                    children: [
                      WidgetSpan(
                        alignment: PlaceholderAlignment.bottom,
                        child: Transform.translate(
                          offset: const Offset(0, 6),
                          child: Text(
                            "م",
                            style: AppTextStyles.brownColor12Regular,
                          ),
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),

                Text(
                  "الصلاة التالية: العصر",
                  style: AppTextStyles.brownColor12Regular,
                ),
                Text("2:50 مساءً", style: AppTextStyles.brownColor12bold),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
