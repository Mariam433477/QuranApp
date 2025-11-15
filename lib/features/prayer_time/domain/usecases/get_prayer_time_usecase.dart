import 'package:project/features/prayer_time/domain/entities/prayer_time_entity.dart';
import 'package:project/features/prayer_time/domain/repositories/prayer_time_repository.dart';

class GetPrayerTimeUseCase {
  final PrayerTimeRepository repository;

  GetPrayerTimeUseCase(this.repository);

  Future<PrayerTimeEntity> call() async {
    return await repository.getPrayerTime();
  }
}

