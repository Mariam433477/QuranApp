import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:project/core/cache_service/cache_service.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit({required CacheService cacheService})
      : _cacheService = cacheService,
        super(_initialTheme(cacheService));

  final CacheService _cacheService;

  static ThemeMode _initialTheme(CacheService cacheService) {
    final isDark = cacheService.isDarkTheme();
    return isDark == true ? ThemeMode.dark : ThemeMode.light;
  }

  bool get isDark => state == ThemeMode.dark;

  Future<void> toggleTheme() async {
    await setTheme(isDark ? ThemeMode.light : ThemeMode.dark);
  }

  Future<void> setTheme(ThemeMode mode) async {
    if (state == mode) return;
    emit(mode);
    await _cacheService.setThemeIsDark(mode == ThemeMode.dark);
  }
}
