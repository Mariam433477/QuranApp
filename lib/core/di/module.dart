import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:project/core/cache_service/cache_service.dart';
import 'package:project/core/cubits/cubit/theme_cubit.dart';
import 'package:project/core/network/api_service/api_service.dart';
import 'package:project/core/network/dio_config.dart';

// Azkar feature imports
import 'package:project/features/azkar/data/datasources/azkar_remote_datasource.dart';
import 'package:project/features/azkar/data/repo/azkar_repository_impl.dart';
import 'package:project/features/azkar/domain/usecases/get_azkar_usecase.dart';
import 'package:project/features/azkar/domain/repositories/azkar_repository.dart';
import 'package:project/features/azkar/presentation/cubits/azkar_cubit/azkar_cubit.dart';

// Prayer Time feature imports
import 'package:project/features/prayer_time/data/datasources/prayer_time_remote_datasource.dart';
import 'package:project/features/prayer_time/data/repo/prayer_time_repository_impl.dart';
import 'package:project/features/prayer_time/domain/usecases/get_prayer_time_usecase.dart';
import 'package:project/features/prayer_time/domain/repositories/prayer_time_repository.dart';
import 'package:project/features/prayer_time/presentation/cubits/prayer_time_cubit/prayer_time_cubit.dart';

GetIt instance = GetIt.instance;

void setupDependencies({required CacheService cacheService}) {
  // Register your dependencies here
  Dio dio = DioConfig.getDio();
  instance.registerSingleton<CacheService>(cacheService);
  instance.registerLazySingleton<ApiService>(() => ApiServiceImpl(dio: dio));
  instance.registerLazySingleton<ThemeCubit>(
    () => ThemeCubit(cacheService: instance.get<CacheService>()),
  );
  // Azkar registrations
  instance.registerLazySingleton<AzkarRemoteDataSource>(
    () => AzkarRemoteDataSourceImpl(apiService: instance.get<ApiService>()),
  );

  instance.registerLazySingleton<AzkarRepository>(
    () => AzkarRepositoryImpl(
      remoteDataSource: instance.get<AzkarRemoteDataSource>(),
    ),
  );

  instance.registerLazySingleton<GetAzkarUseCase>(
    () => GetAzkarUseCase(instance.get<AzkarRepository>()),
  );

  // Cubit / Bloc factories
  instance.registerLazySingleton<AzkarCubit>(
    () => AzkarCubit(getAzkarUseCase: instance.get<GetAzkarUseCase>()),
  );

  // Prayer Time registrations
  instance.registerLazySingleton<PrayerTimeRemoteDataSource>(
    () => PrayerTimeRemoteDataSourceImpl(apiService: instance.get<ApiService>()),
  );

  instance.registerLazySingleton<PrayerTimeRepository>(
    () => PrayerTimeRepositoryImpl(
      remoteDataSource: instance.get<PrayerTimeRemoteDataSource>(),
    ),
  );

  instance.registerLazySingleton<GetPrayerTimeUseCase>(
    () => GetPrayerTimeUseCase(instance.get<PrayerTimeRepository>()),
  );

  // Cubit / Bloc factories
  instance.registerFactory<PrayerTimeCubit>(
    () => PrayerTimeCubit(getPrayerTimeUseCase: instance.get<GetPrayerTimeUseCase>()),
  );
}
