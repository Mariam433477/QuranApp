import 'package:equatable/equatable.dart';

class PrayerTimeEntity extends Equatable {
  final String? fajr;
  final String? sunrise;
  final String? dhuhr;
  final String? asr;
  final String? maghrib;
  final String? isha;
  final String? date;
  final String? city;
  final String? country;

  const PrayerTimeEntity({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
    required this.date,
    required this.city,
    required this.country,
  });

  List<PrayerTimeItem> get prayerTimes => [
    PrayerTimeItem(name: 'الفجر', time: fajr ?? ''),
    PrayerTimeItem(name: 'الشروق', time: sunrise ?? ''),
    PrayerTimeItem(name: 'الظهر', time: dhuhr ?? ''),
    PrayerTimeItem(name: 'العصر', time: asr ?? ''),
    PrayerTimeItem(name: 'المغرب', time: maghrib ?? ''),
    PrayerTimeItem(name: 'العشاء', time: isha ?? ''),
  ];

  @override
  List<Object?> get props => [
    fajr,
    sunrise,
    dhuhr,
    asr,
    maghrib,
    isha,
    date,
    city,
    country,
  ];
}

class PrayerTimeItem extends Equatable {
  final String name;
  final String time;

  const PrayerTimeItem({
    required this.name,
    required this.time,
  });

  @override
  List<Object?> get props => [name, time];
}

