import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:project/core/app_theme/app_colors.dart';
import 'package:project/features/prayer_time/presentation/cubits/prayer_time_cubit/prayer_time_cubit.dart';
import 'package:project/features/prayer_time/presentation/widgets/prayer_time_card.dart';

final class PrayerTimeBody extends StatelessWidget {
  const PrayerTimeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PrayerTimeCubit, PrayerTimeState>(
      builder: (context, state) {
        if (state is PrayerTimeLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is PrayerTimeLoaded) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Date and Location Info
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.lightBrown9CColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        state.prayerTime.date ?? '',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor2,
                        ),
                      ),
                      const Gap(8),
                      Text(
                        '${state.prayerTime.city}, ${state.prayerTime.country}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.primaryColor2,
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(24),
                // Prayer Times List
                ...state.prayerTime.prayerTimes.map(
                  (prayer) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: PrayerTimeCard(
                      prayerName: prayer.name,
                      prayerTime: prayer.time,
                    ),
                  ),
                ),
              ],
            ),
          );
        } else if (state is PrayerTimeError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const Gap(16),
                Text(
                  'حدث خطأ',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColors.primaryColor2,
                  ),
                ),
                const Gap(8),
                Text(
                  state.message,
                  style: const TextStyle(fontSize: 14),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        } else {
          return const Center(child: Text("لا توجد بيانات"));
        }
      },
    );
  }
}
