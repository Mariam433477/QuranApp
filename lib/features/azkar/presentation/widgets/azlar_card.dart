import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:project/core/utils/extensions.dart';
import 'package:project/core/cache_service/cache_service.dart';
import 'package:project/core/di/module.dart';

import '../../../../core/app_theme/app_colors.dart';
// import '../../domain/entities/azkar_entity.dart';
import '../../domain/entities/azkar_entity.dart';
import '../screens/zikr_screen.dart';

final class AzlarCard extends StatefulWidget {
  final List<ZikrEntity> azkar;
  const AzlarCard({super.key, required this.azkar});

  @override
  State<AzlarCard> createState() => _AzlarCardState();
}

class _AzlarCardState extends State<AzlarCard> {
  late final CacheService _cacheService;
  late final String _categoryId;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _cacheService = instance.get<CacheService>();
    _categoryId = widget.azkar.isNotEmpty ? widget.azkar[0].category : '';
    _checkFavoriteStatus();
  }

  void _checkFavoriteStatus() {
    setState(() {
      _isFavorite = _cacheService.isFavoriteAzkarId(_categoryId);
    });
  }

  Future<void> _toggleFavorite() async {
    if (_isFavorite) {
      await _cacheService.removeFavoriteAzkarId(_categoryId);
    } else {
      await _cacheService.addFavoriteAzkarId(_categoryId);
    }
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.azkar.isNotEmpty ? widget.azkar[0].category : '';
    return GestureDetector(
      onTap: () {
        context.to(ZikrScreen(azkar: widget.azkar, title: title));
      },
      child: Container(
        width: double.infinity,
        height: 80,
        decoration: BoxDecoration(
          color: AppColors.primaryColor2,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Gap(20),
            Expanded(
              child: Text(
                title,
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            GestureDetector(
              onTap: () => _toggleFavorite(),
              child: Icon(
                _isFavorite ? Icons.star_rounded : Icons.star_border_rounded,
                color: _isFavorite ? AppColors.lightBrownColor : Colors.white,
                size: 34,
              ),
            ),
            Gap(20),
          ],
        ),
      ),
    );
  }
}
