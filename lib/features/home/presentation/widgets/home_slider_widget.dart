import 'package:flutter/material.dart';

import '../../../../core/constants/page_data.dart';
import '../../../../core/app_theme/app_colors.dart';
import '../../../../core/resources/app_icons.dart';
import '../../../../core/resources/app_text_styles.dart';
import 'indicator_page.dart';

class HomeSliderWidget extends StatelessWidget {
  const HomeSliderWidget({super.key, required this.pageIndex});

  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: double.infinity,
          height: 170,
          decoration: BoxDecoration(
            color: AppColors.lightBrownColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            margin: EdgeInsets.only(left: 10),
            decoration: BoxDecoration(
              color: AppColors.darkBlackColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 20.0,
                horizontal: 20,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        PageData.pagesData[pageIndex].verse,
                        style: AppTextStyles.lightBrown9CColor24Regular,
                      ),
                      Image.asset(AppIcons.heart, width: 35, height: 35),
                    ],
                  ),
                  SizedBox(height: 20),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(
                      PageData.pagesData[pageIndex].translation,
                      style: AppTextStyles.whiteColor16Regular,
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        PageData.pagesData[pageIndex].verseInfo,
                        style: AppTextStyles.lightBrown9CColor8Regular,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 10),
        IndicatorPage(pageIndex: pageIndex),
      ],
    );
  }
}
