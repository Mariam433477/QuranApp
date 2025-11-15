import 'package:flutter/material.dart';
import 'package:project/core/app_theme/app_colors.dart';
import 'package:project/core/cache_service/cache_service.dart';
import 'package:project/core/di/module.dart';
import 'package:project/core/resources/app_icons.dart';
import 'package:project/core/resources/app_text_styles.dart';
import 'package:project/core/utils/extensions.dart';
import 'package:project/features/home/presentation/screens/home_screen.dart';
import 'package:project/features/onboarding/presentation/screens/widgets/custom_outlined_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Center(
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppIcons.onboarding),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: theme.scaffoldBackgroundColor.withValues(alpha: .8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Image.asset(
                      AppIcons.besmImage,
                      width: 300,
                      color: theme.textTheme.bodyLarge?.color,
                    ),
                    SizedBox(height: 20),
                    Image.asset(AppIcons.onboardingImage),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "تطبيق العبادات",
                          style: AppTextStyles.blackColor32Bold.copyWith(
                            color: theme.textTheme.bodyLarge?.color,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "تعلم الدين الاسلامي عن طريق تصنيفات وملفات وشروحات ومحاضرات ٫٫الخ , يوفر أوقات الصلاة وخطب والقرآن الكريم كامل مع توفير تفسير وقراءة بالصوت ٫٫ اكتشف المزيد بنفسك",
                          style: AppTextStyles.blackColor16Regular.copyWith(
                            color: theme.textTheme.bodyLarge!.color!.withValues(
                              alpha: .5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    CustomOutlinedButton(
                      text: "أبدأ الآن",
                      
                      onPressed: () async {
                        final cacheService = instance.get<CacheService>();
                        await cacheService.setOnboardingCompleted(true);
                        if (context.mounted) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const HomeScreen()),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
