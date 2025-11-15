import 'package:project/features/azkar/domain/entities/azkar_entity.dart';

abstract class AzkarRepository {
  /// Fetches the Azkar entity
  Future<AzkarEntity> getAzkar();
}
