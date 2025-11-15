import 'package:project/features/prayer_time/domain/entities/prayer_time_entity.dart';

abstract class PrayerTimeRepository {
  /// Fetches the Prayer Time entity
  Future<PrayerTimeEntity> getPrayerTime();
}

