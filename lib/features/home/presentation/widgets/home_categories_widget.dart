import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/constants/data_grid_conatants.dart';
import 'package:project/core/app_theme/app_colors.dart';
import 'package:project/core/resources/app_text_styles.dart';
import 'package:project/core/utils/extensions.dart';
import 'package:project/features/azkar/presentation/screens/azkar_screen.dart';
import 'package:project/features/azkar/presentation/screens/zikr_screen.dart';

import '../../../azkar/presentation/cubits/azkar_cubit/azkar_cubit.dart';

class HomeCategoriesWidget extends StatelessWidget {
  const HomeCategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      itemCount: DataGridConstants.gridItems.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            if (index == 4) {
              context.to(AzkarScreen());
            } else if (index == 1) {
              final azkarCubit = context.read<AzkarCubit>();
              final tsabehList = azkarCubit.tsabehList;
              if (tsabehList.isEmpty) return;
              final title = tsabehList[0].category;
              context.to(ZikrScreen(azkar: tsabehList, title: title));
            }
          },
          child: Container(
            width: double.infinity,
            height: 170,
            decoration: BoxDecoration(
              color: AppColors.primaryColor2,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              margin: EdgeInsets.only(bottom: 5),
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset(
                    DataGridConstants.gridItems[index].image,
                    width: 52,
                  ),
                  Text(
                    DataGridConstants.gridItems[index].type.length > 12
                        ? '${DataGridConstants.gridItems[index].type.substring(0, 13)}...'
                        : DataGridConstants.gridItems[index].type,
                    style: AppTextStyles.brownColor14Regular,
                  ),
                ],
              ),
            ),
          ),
        );
      },
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 10,
        mainAxisSpacing: 20,
        crossAxisCount: 3,
        childAspectRatio: 0.9,
      ),
    );
  }
}
