import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:project/features/azkar/domain/usecases/get_azkar_usecase.dart';
import 'package:project/features/azkar/domain/entities/azkar_entity.dart';

part 'azkar_state.dart';

class AzkarCubit extends Cubit<AzkarState> {
  final GetAzkarUseCase getAzkarUseCase;
  
  AzkarCubit({required this.getAzkarUseCase}) : super(AzkarInitial());

  List<ZikrEntity> tsabehList = [];

  /// Loads azkar from the use case and emits states
  Future<void> getAzkar() async {
    emit(AzkarLoading());
    try {
      final AzkarEntity azkar = await getAzkarUseCase();
      // get tsabeh list from azkar
      tsabehList = azkar.tasbeeh;
      emit(AzkarLoaded(azkar));
    } catch (e) {
      emit(AzkarError(e.toString()));
    }
  }
}
