import 'package:project/core/resources/app_icons.dart';
import 'package:project/features/home/ui_model/grid_model.dart';

class DataGridConstants{
  DataGridConstants._();
  static List<GridModel> gridItems = [
    GridModel(image: AppIcons.doaa, type: 'الأدعية'),
    GridModel(image: AppIcons.tsabeeh, type: 'التسبيح الالكتروني'),
    GridModel(image: AppIcons.allah, type: 'أسماء الله الحسني'),
    GridModel(image: AppIcons.quran, type: 'القرأن'),
    GridModel(image: AppIcons.azkar, type: 'الأذكار'),
    GridModel(image: AppIcons.ahadys, type: 'الأحاديث'),
  ];


}