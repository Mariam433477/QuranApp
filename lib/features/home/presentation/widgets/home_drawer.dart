import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/cubits/cubit/theme_cubit.dart';
import 'package:project/core/di/module.dart';
import 'package:project/core/resources/app_icons.dart';
import 'package:project/core/utils/extensions.dart';
import 'package:project/features/azkar/domain/entities/azkar_entity.dart';
import 'package:project/features/azkar/presentation/cubits/azkar_cubit/azkar_cubit.dart';
import 'package:project/features/azkar/presentation/screens/zikr_screen.dart';

class HomeDrawer extends StatefulWidget {
  const HomeDrawer({super.key, required this.favoriteAzkarIds});

  final List<String> favoriteAzkarIds;

  @override
  State<HomeDrawer> createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {
  List<ZikrEntity> _getFavoriteAzkarByCategory(
    String categoryId,
    AzkarEntity azkar,
  ) {
    // Search through all azkar lists to find matching category
    for (final azkarList in azkar.allAzkarLists) {
      if (azkarList.isNotEmpty && azkarList[0].category == categoryId) {
        return azkarList;
      }
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image header similar to onboarding
            SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 16),
                  Image.asset(AppIcons.onboardingImage, height: 160),
                ],
              ),
            ),
            // Settings and favorites section
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "الإعدادات",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    BlocBuilder<ThemeCubit, ThemeMode>(
                      builder: (context, themeMode) {
                        return SwitchListTile(
                          value: themeMode == ThemeMode.dark,
                          onChanged: (_) =>
                              context.read<ThemeCubit>().toggleTheme(),
                          title: const Text("الوضع الداكن"),
                        );
                      },
                    ),
                    const Divider(height: 32),
                    Text(
                      "الأذكار المفضلة",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: widget.favoriteAzkarIds.isEmpty
                          ? const Center(child: Text("لا توجد أذكار مفضلة بعد"))
                          : BlocBuilder<AzkarCubit, AzkarState>(
                              builder: (context, state) {
                                if (state is AzkarLoaded) {
                                  final favoriteAzkar = widget.favoriteAzkarIds
                                      .map(
                                        (categoryId) => {
                                          'id': categoryId,
                                          'azkar': _getFavoriteAzkarByCategory(
                                            categoryId,
                                            state.azkar,
                                          ),
                                        },
                                      )
                                      .where(
                                        (item) =>
                                            (item['azkar'] as List<ZikrEntity>)
                                                .isNotEmpty,
                                      )
                                      .toList();

                                  if (favoriteAzkar.isEmpty) {
                                    return const Center(
                                      child: Text("لا توجد أذكار مفضلة بعد"),
                                    );
                                  }

                                  return ListView.separated(
                                    itemCount: favoriteAzkar.length,
                                    separatorBuilder: (_, __) =>
                                        const Divider(height: 1),
                                    itemBuilder: (_, index) {
                                      final item = favoriteAzkar[index];
                                      final categoryId = item['id'] as String;
                                      final azkar =
                                          item['azkar'] as List<ZikrEntity>;
                                      final title = azkar.isNotEmpty
                                          ? azkar[0].category
                                          : categoryId;

                                      return ListTile(
                                        leading: const Icon(
                                          Icons.star_rounded,
                                          color: Colors.amber,
                                          size: 30,
                                        ),
                                        title: Text(title),
                                        onTap: () {
                                          Navigator.pop(context);
                                          context.to(
                                            ZikrScreen(
                                              azkar: azkar,
                                              title: title,
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  );
                                } else if (state is AzkarLoading) {
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                } else {
                                  return ListView.separated(
                                    itemCount: widget.favoriteAzkarIds.length,
                                    separatorBuilder: (_, __) =>
                                        const Divider(height: 1),
                                    itemBuilder: (_, index) {
                                      final id = widget.favoriteAzkarIds[index];
                                      return ListTile(
                                        leading: const Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                        ),
                                        title: Text(id),
                                      );
                                    },
                                  );
                                }
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
