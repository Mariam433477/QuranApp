import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'zikr_counter_state.dart';

class ZikrCounterCubit extends Cubit<ZikrCounterState> {
  ZikrCounterCubit({required int totalZikrCount})
      : super(ZikrCounterState(
          currentIndex: 0,
          counters: {0: 0},
          totalZikrCount: totalZikrCount,
        ));

  /// Updates the current page index
  void changePage(int index, int totalZikrCount) {
    final currentState = state;
    final counters = Map<int, int>.from(currentState.counters);
    
    // Initialize counter to 0 only if it doesn't exist yet
    if (!counters.containsKey(index)) {
      counters[index] = 0;
    }

    emit(currentState.copyWith(
      currentIndex: index,
      counters: counters,
      totalZikrCount: totalZikrCount,
    ));
  }

  /// Increments the counter for the current page
  void incrementCounter(int totalZikrCount) {
    final currentState = state;
    final currentCount = currentState.counters[currentState.currentIndex] ?? 0;

    if (currentCount < totalZikrCount) {
      final counters = Map<int, int>.from(currentState.counters);
      counters[currentState.currentIndex] = currentCount + 1;

      final hasReachedMax = counters[currentState.currentIndex]! >= totalZikrCount;

      emit(currentState.copyWith(
        counters: counters,
        totalZikrCount: totalZikrCount,
        shouldMoveToNextPage: hasReachedMax,
      ));
    }
  }

  /// Resets the shouldMoveToNextPage flag after navigation
  void resetNavigationFlag() {
    emit(state.copyWith(shouldMoveToNextPage: false));
  }

  /// Gets the current count for the current page
  int getCurrentCount() {
    return state.counters[state.currentIndex] ?? 0;
  }
}

