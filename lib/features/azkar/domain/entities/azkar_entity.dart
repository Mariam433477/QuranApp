import 'package:equatable/equatable.dart';

class AzkarEntity extends Equatable {
  final List<ZikrEntity> morningAzkar;
  final List<ZikrEntity> eveningAzkar;
  final List<ZikrEntity> postPrayerAzkar;
  final List<ZikrEntity> tasbeeh;
  final List<ZikrEntity> sleepAzkar;
  final List<ZikrEntity> wakeUpAzkar;

  const AzkarEntity({
    required this.morningAzkar,
    required this.eveningAzkar,
    required this.postPrayerAzkar,
    required this.tasbeeh,
    required this.sleepAzkar,
    required this.wakeUpAzkar,
  });
    List<List<ZikrEntity>> get allAzkarLists => [
        morningAzkar,
        eveningAzkar,
        postPrayerAzkar,
        tasbeeh,
        sleepAzkar,
        wakeUpAzkar,
      ];

  @override
  List<Object?> get props => [
    morningAzkar,
    eveningAzkar,
    postPrayerAzkar,
    tasbeeh,
    sleepAzkar,
    wakeUpAzkar,
  ];
}

class ZikrEntity extends Equatable {
  final String category;
  final String count;
  final String description;
  final String reference;
  final String content;

  const ZikrEntity({
    required this.category,
    required this.count,
    required this.description,
    required this.reference,
    required this.content,
  });

  @override
  List<Object?> get props => [category, count, description, reference, content];
}
