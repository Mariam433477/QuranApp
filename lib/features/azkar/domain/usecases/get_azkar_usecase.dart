import 'package:project/features/azkar/domain/entities/azkar_entity.dart';
import 'package:project/features/azkar/domain/repositories/azkar_repository.dart';

class GetAzkarUseCase {
  final AzkarRepository repository;

  GetAzkarUseCase(this.repository);

  Future<AzkarEntity> call() async {
    return await repository.getAzkar();
  }
}
