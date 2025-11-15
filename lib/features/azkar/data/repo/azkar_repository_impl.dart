import 'package:project/features/azkar/data/datasources/azkar_remote_datasource.dart';
import 'package:project/features/azkar/domain/entities/azkar_entity.dart';
import 'package:project/features/azkar/domain/repositories/azkar_repository.dart';

class AzkarRepositoryImpl implements AzkarRepository {
  final AzkarRemoteDataSource remoteDataSource;

  AzkarRepositoryImpl({required this.remoteDataSource});

  @override
  Future<AzkarEntity> getAzkar() async {
    final model = await remoteDataSource.fetchAzkar();

    List<ZikrEntity> map(List<dynamic> source) {
      return source
          .whereType<dynamic>()
          .map<ZikrEntity>((e) {
            if (e is Map<String, dynamic>) {
              return ZikrEntity(
                category: e['category']?.toString() ?? '',
                count: e['count']?.toString() ?? '',
                description: e['description']?.toString() ?? '',
                reference: e['reference']?.toString() ?? '',
                content: e['content']?.toString() ?? '',
              );
            }
            // If element is already Zikr model from data layer
            try {
              // model.Zikr in data layer has same properties
              return ZikrEntity(
                category: (e as dynamic).category?.toString() ?? '',
                count: (e as dynamic).count?.toString() ?? '',
                description: (e as dynamic).description?.toString() ?? '',
                reference: (e as dynamic).reference?.toString() ?? '',
                content: (e as dynamic).content?.toString() ?? '',
              );
            } catch (_) {
              return ZikrEntity(
                category: '',
                count: '',
                description: '',
                reference: '',
                content: '',
              );
            }
          })
          .toList(growable: false);
    }

    return AzkarEntity(
      morningAzkar: map(model.morningAzkar),
      eveningAzkar: map(model.eveningAzkar),
      postPrayerAzkar: map(model.postPrayerAzkar),
      tasbeeh: map(model.tasbeeh),
      sleepAzkar: map(model.sleepAzkar),
      wakeUpAzkar: map(model.wakeUpAzkar),
    );
  }
}
