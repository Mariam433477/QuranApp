import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/cache_service/cache_service.dart';
import 'package:project/core/di/module.dart';
import 'package:project/features/azkar/presentation/cubits/azkar_cubit/azkar_cubit.dart';
import 'package:project/features/home/presentation/widgets/header_home.dart';
import 'package:project/features/home/presentation/widgets/home_drawer.dart';
import 'package:project/features/home/presentation/widgets/home_tab_bar_widget.dart';
import 'package:project/features/prayer_time/presentation/cubits/prayer_time_cubit/prayer_time_cubit.dart';

import '../widgets/home_header_widget.dart';
import '../widgets/home_row_widget.dart';
import '../widgets/home_slider_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  List<String> _favoriteAzkarIds = const [];

  @override
  void initState() {
    super.initState();
    _loadFavoriteAzkar();
    // Fetch azkar data when home screen loads
    instance.get<AzkarCubit>().getAzkar();
  }

  void _loadFavoriteAzkar() {
    final cacheService = instance.get<CacheService>();
    setState(() {
      _favoriteAzkarIds = cacheService.getFavoriteAzkarIds();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: instance.get<AzkarCubit>()),
        BlocProvider(
          create: (context) => instance.get<PrayerTimeCubit>()..getPrayerTime(),
        ),
      ],
      child: Scaffold(
        key: _scaffoldKey,
        drawer: HomeDrawer(favoriteAzkarIds: _favoriteAzkarIds),
        onDrawerChanged: (isOpened) {
          if (isOpened) _loadFavoriteAzkar();
        },
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  HeaderHome(
                    onMenuTap: () {
                      _scaffoldKey.currentState?.openDrawer();
                    },
                  ),
                  const SizedBox(height: 20),
                  const HomeHeaderWidget(pageIndex: 0),
                  const SizedBox(height: 20),
                  const HomeRowWidget(),
                  const SizedBox(height: 20),
                  const HomeSliderWidget(pageIndex: 0),
                  const SizedBox(height: 30),
                  const HomeTabBarWidget(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
