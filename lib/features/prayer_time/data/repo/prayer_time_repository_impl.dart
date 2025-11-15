import 'package:project/features/prayer_time/data/datasources/prayer_time_remote_datasource.dart';
import 'package:project/features/prayer_time/domain/entities/prayer_time_entity.dart';
import 'package:project/features/prayer_time/domain/repositories/prayer_time_repository.dart';

class PrayerTimeRepositoryImpl implements PrayerTimeRepository {
  final PrayerTimeRemoteDataSource remoteDataSource;

  PrayerTimeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<PrayerTimeEntity> getPrayerTime() async {
    final model = await remoteDataSource.fetchPrayerTime();

    return PrayerTimeEntity(
      fajr: model.data?.timings?.fajr,
      sunrise: model.data?.timings?.sunrise,
      dhuhr: model.data?.timings?.dhuhr,
      asr: model.data?.timings?.asr,
      maghrib: model.data?.timings?.maghrib,
      isha: model.data?.timings?.isha,
      date: model.data?.date?.readable,
      city: 'Cairo', // You can extract from URL or make it dynamic
      country: 'Egypt', // You can extract from URL or make it dynamic
    );
  }
}

