import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:project/core/utils/extensions.dart';
import '../../../../core/app_theme/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../domain/entities/azkar_entity.dart';
import '../cubits/zikr_counter_cubit/zikr_counter_cubit.dart';

part '../widgets/azkar_bottom_counter_banner.dart';

class ZikrScreen extends StatefulWidget {
  final List<ZikrEntity> azkar;
  final String title;

  const ZikrScreen({super.key, required this.azkar, required this.title});

  @override
  State<ZikrScreen> createState() => _ZikrScreenState();
}

class _ZikrScreenState extends State<ZikrScreen> {
  late PageController _pageController;
  late ZikrCounterCubit _counterCubit;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    final initialTotalCount = widget.azkar.isNotEmpty
        ? (int.tryParse(widget.azkar[0].count) ?? 0)
        : 0;
    _counterCubit = ZikrCounterCubit(totalZikrCount: initialTotalCount);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _counterCubit.close();
    super.dispose();
  }

  int _getTotalZikrCount(int index) {
    if (index < widget.azkar.length) {
      return int.tryParse(widget.azkar[index].count) ?? 0;
    }
    return 0;
  }

  void _onPageChanged(int index) {
    final totalZikrCount = _getTotalZikrCount(index);
    _counterCubit.changePage(index, totalZikrCount);
  }

  void _incrementCount() {
    final currentState = _counterCubit.state;
    final totalZikrCount = _getTotalZikrCount(currentState.currentIndex);
    _counterCubit.incrementCounter(totalZikrCount);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _counterCubit,
      child: BlocListener<ZikrCounterCubit, ZikrCounterState>(
        listenWhen: (previous, current) =>
            current.shouldMoveToNextPage && !previous.shouldMoveToNextPage,
        listener: (context, state) {
          if (state.shouldMoveToNextPage &&
              state.currentIndex < widget.azkar.length - 1) {
            Future.delayed(const Duration(milliseconds: 50), () {
              if (mounted) {
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
                _counterCubit.resetNavigationFlag();
              }
            });
          }
        },
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                // 🕋 Header
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor2,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          context.back();
                        },
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: AppColors.whiteColor,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          widget.title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      Icon(Icons.access_time, color: AppColors.whiteColor),
                    ],
                  ),
                ),

                // 📖 PageView - Content area takes all remaining space
                Expanded(
                  child: GestureDetector(
                    onTap: _incrementCount,
                    child: BlocBuilder<ZikrCounterCubit, ZikrCounterState>(
                      buildWhen: (previous, current) =>
                          previous.currentIndex != current.currentIndex,
                      builder: (context, state) {
                        return PageView.builder(
                          controller: _pageController,
                          onPageChanged: _onPageChanged,
                          itemCount: widget.azkar.length,
                          itemBuilder: (context, index) {
                            final zikr = widget.azkar[index];
                            return Padding(
                              padding: const EdgeInsets.all(16),
                              child: DottedBorder(
                                options: RoundedRectDottedBorderOptions(
                                  radius: Radius.circular(8),
                                  color: AppColors.primaryColor2,
                                  strokeWidth: 2,
                                  dashPattern: const [6, 4],
                                ),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color:
                                        context.theme.scaffoldBackgroundColor,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        const SizedBox(height: 10),
                                        Text(
                                          zikr.content,
                                          textAlign: TextAlign.center,
                                          style: AppTextStyles
                                              .blackColor16Regular
                                              .copyWith(
                                                color: context
                                                    .theme
                                                    .textTheme
                                                    .bodyLarge
                                                    ?.color,
                                              ),
                                        ),
                                        const SizedBox(height: 20),
                                        if (zikr.reference.isNotEmpty)
                                          Text(
                                            zikr.reference,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              color: AppColors.darkBlackColor,
                                              fontSize: 14,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),

                // Bottom Banner with counter - Optimized with buildWhen
                BlocBuilder<ZikrCounterCubit, ZikrCounterState>(
                  buildWhen: (previous, current) {
                    // Only rebuild if the current page's counter changed, page changed, or total count changed
                    final previousCount =
                        previous.counters[previous.currentIndex] ?? 0;
                    final currentCount =
                        current.counters[current.currentIndex] ?? 0;
                    return previousCount != currentCount ||
                        previous.currentIndex != current.currentIndex ||
                        previous.totalZikrCount != current.totalZikrCount;
                  },
                  builder: (context, state) {
                    return _BottomCounterBanner(
                      currentIndex: state.currentIndex,
                      totalCount: widget.azkar.length,
                      currentCount: state.counters[state.currentIndex] ?? 0,
                      totalZikrCount: state.totalZikrCount,
                      onTap: _incrementCount,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
