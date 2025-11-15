import 'package:flutter/material.dart';
import 'package:project/core/app_theme/app_colors.dart';
import 'package:project/features/home/presentation/widgets/home_categories_widget.dart';

import '../../../prayer_time/presentation/widgets/prayer_time_body.dart';

class HomeTabBarWidget extends StatefulWidget {
  const HomeTabBarWidget({super.key});

  @override
  State<HomeTabBarWidget> createState() => _HomeTabBarWidgetState();
}

class _HomeTabBarWidgetState extends State<HomeTabBarWidget>
    with TickerProviderStateMixin {
  late final TabController _tabController;

  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    // تزامن PageView مع TabBar
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 3, horizontal: 3),
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.primaryColor2,
            borderRadius: BorderRadius.circular(10),
          ),
          child: TabBar(
            labelColor: AppColors.whiteColor,
            unselectedLabelColor: AppColors.whiteColor,
            tabs: [
              Tab(text: "جميع التصنيفات"),
              Tab(text: "كل الوسائط"),
              Tab(text: "أوقات الصلاة"),
            ],
            controller: _tabController,
            dividerColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.lightBrownColor,
            ),
            //    indicatorSize: TabBarIndicatorSize.tab,
            // indicatorColor: Colors.pink,indicatorWeight:5 ,
          ),
        ),
        SizedBox(height: 20),
        SizedBox(
          height: 300,
          child: TabBarView(
            controller: _tabController,
            children: [
              HomeCategoriesWidget(),
              Center(child: Text("Tab2")),
              const PrayerTimeBody(),
            ],
          ),
        ),
      ],
    );
  }
}
