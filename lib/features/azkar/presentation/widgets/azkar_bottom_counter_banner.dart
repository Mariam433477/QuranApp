part of '../screens/zikr_screen.dart';

class _BottomCounterBanner extends StatelessWidget {
  final int currentIndex;
  final int totalCount;
  final int currentCount;
  final int totalZikrCount;
  final VoidCallback onTap;

  const _BottomCounterBanner({
    required this.currentIndex,
    required this.totalCount,
    required this.currentCount,
    required this.totalZikrCount,
    required this.onTap,
  });

  String _getCountText(int count) {
    // Convert number to Arabic numerals
    final arabicNumerals = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    if (count == 0) return '٠';

    String result = '';
    int num = count;
    while (num > 0) {
      result = arabicNumerals[num % 10] + result;
      num ~/= 10;
    }
    return result;
  }

  String _getCountLabel(int count) {
    if (count == 1) return 'مرة واحدة';
    if (count == 2) return 'مرتين';
    return '$count مرة';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: context.theme.scaffoldBackgroundColor, // Light beige background
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Left section - "الذكر X من Y"
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.primaryColor2,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Spacer(),
                Text(
                  "الذكر ${currentIndex + 1} من $totalCount",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Spacer(flex: 5),
                SizedBox(width: 4),
                Spacer(flex: 2),

                Text(
                  _getCountLabel(totalZikrCount),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Spacer(flex: 2),
              ],
            ),
          ),

          // const SizedBox(width: 16),

          // // Center section - Circular counter
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: 88,
              height: 88,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.theme.scaffoldBackgroundColor,
              ),
              child: Container(
                width: 75,
                height: 75,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: context
                      .theme
                      .scaffoldBackgroundColor, // Light beige center
                  shape: BoxShape.circle,
                ),
                child: SizedBox(
                  width: 68,
                  height: 68,
                  child: CircularProgressIndicator(
                    strokeWidth: 4,
                    backgroundColor: AppColors.primaryColor2.withValues(
                      alpha: 0.2,
                    ),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.primaryColor2,
                    ),
                    value: totalZikrCount > 0
                        ? currentCount / totalZikrCount
                        : 0,
                    color: AppColors.primaryColor2,
                  ),
                ),
              ),
            ),
          ),
          Text(
            _getCountText(currentCount),
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor2,
            ),
          ),
        ],
      ),
    );
  }
}
