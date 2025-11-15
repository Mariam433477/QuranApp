part of 'zikr_counter_cubit.dart';

class ZikrCounterState extends Equatable {
  final int currentIndex;
  final Map<int, int> counters; // Map of page index to counter value
  final int totalZikrCount;
  final bool shouldMoveToNextPage;

  const ZikrCounterState({
    required this.currentIndex,
    required this.counters,
    required this.totalZikrCount,
    this.shouldMoveToNextPage = false,
  });

  ZikrCounterState copyWith({
    int? currentIndex,
    Map<int, int>? counters,
    int? totalZikrCount,
    bool? shouldMoveToNextPage,
  }) {
    return ZikrCounterState(
      currentIndex: currentIndex ?? this.currentIndex,
      counters: counters ?? this.counters,
      totalZikrCount: totalZikrCount ?? this.totalZikrCount,
      shouldMoveToNextPage: shouldMoveToNextPage ?? this.shouldMoveToNextPage,
    );
  }

  @override
  List<Object?> get props => [
        currentIndex,
        counters,
        totalZikrCount,
        shouldMoveToNextPage,
      ];
}

