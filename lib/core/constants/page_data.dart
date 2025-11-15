import 'package:project/features/home/ui_model/page_model.dart';

import '../resources/app_icons.dart';

class PageData{
  PageData._();
  static List<PageModel> pagesData = const [
    PageModel(
      image: AppIcons.h1,
      prayerName: "الظهر",
      time: "11:45",
      nextPrayer: "العصر",
      nextTime: "2:50 مساءً",
      verse: "الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ",
      translation: "All praise and thanks be to the Lord of the worlds.",
      verseInfo: "سورة الفاتحة - الجزء الثلاثون  - آية ١",
    ),
    PageModel(
      image: AppIcons.h2,
      prayerName: "العصر",
      time: "2:50",
      nextPrayer: "المغرب",
      nextTime: "5:30 مساءً",
      verse: "بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيم",
      translation: "In the name of Allah, the Most Gracious, the Most Merciful.",
      verseInfo: "سورة الفاتحة - الجزء الثلاثون  - آية ٢",
    ),
    PageModel(
      image: AppIcons.h3,
      prayerName: "المغرب",
      time: "5:30",
      nextPrayer: "العشاء",
      nextTime: "6:45 مساءً",
      verse: "الْحَمْدُ لِلَّهِ عَلَى كُلِّ شَيْءٍ",
      translation: "All praise be to Allah for everything.",
      verseInfo: "سورة الفاتحة - الجزء الثلاثون  - آية ٣",
    ),
  ];

}