import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:project/core/app_theme/app_theme.dart';
import 'package:project/core/cache_service/cache_service.dart';
import 'package:project/core/cubits/cubit/theme_cubit.dart';
import 'package:project/core/di/module.dart';
import 'package:project/features/home/presentation/screens/home_screen.dart';
import 'package:project/features/onboarding/presentation/screens/onboarding_screen.dart';

class QuraanApp extends StatefulWidget {
  const QuraanApp({super.key});

  @override
  State<QuraanApp> createState() => _QuraanAppState();
}

class _QuraanAppState extends State<QuraanApp> {
  Widget? _initialScreen;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _checkOnboardingStatus();
  }

  Future<void> _checkOnboardingStatus() async {
    final cacheService = instance.get<CacheService>();
    final isOnboardingCompleted = cacheService.isOnboardingCompleted();
    
    setState(() {
      _initialScreen = isOnboardingCompleted 
          ? const HomeScreen() 
          : const OnboardingScreen();
      _isLoading = false;
    });
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return MaterialApp(
          locale: const Locale('ar'),
          supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: AppTheme.lightTheme(),
          darkTheme: AppTheme.darkTheme(),
          themeMode: themeMode,
          debugShowCheckedModeBanner: false,
          home: _isLoading 
              ? const Scaffold(
                  body: Center(
                    child: CircularProgressIndicator(),
                  ),
                )
              : _initialScreen ?? const OnboardingScreen(),
        );
      },
    );
  }
}
