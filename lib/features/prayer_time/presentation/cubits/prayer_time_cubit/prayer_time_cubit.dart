import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:project/features/prayer_time/domain/usecases/get_prayer_time_usecase.dart';
import 'package:project/features/prayer_time/domain/entities/prayer_time_entity.dart';

part 'prayer_time_state.dart';

class PrayerTimeCubit extends Cubit<PrayerTimeState> {
  final GetPrayerTimeUseCase getPrayerTimeUseCase;
  
  PrayerTimeCubit({required this.getPrayerTimeUseCase}) : super(PrayerTimeInitial());

  /// Loads prayer time from the use case and emits states
  Future<void> getPrayerTime() async {
    emit(PrayerTimeLoading());
    try {
      final PrayerTimeEntity prayerTime = await getPrayerTimeUseCase();
      emit(PrayerTimeLoaded(prayerTime));
    } catch (e) {
      emit(PrayerTimeError(e.toString()));
    }
  }
}

