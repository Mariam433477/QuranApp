import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/cache_service/cache_service.dart';
import 'package:project/core/cubits/cubit/theme_cubit.dart';
import 'package:project/core/di/module.dart';
import 'package:project/quraan_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final cacheService = CacheServiceImp();
  await cacheService.init();
  setupDependencies(cacheService: cacheService);
  final themeCubit = instance.get<ThemeCubit>();
  runApp(
    BlocProvider.value(
      value: themeCubit,
      child: const QuraanApp(),
    ),
  );
}
