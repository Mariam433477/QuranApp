import 'package:equatable/equatable.dart';

class AzkarModel extends Equatable {
  final List<Zikr> morningAzkar;
  final List<Zikr> eveningAzkar;
  final List<Zikr> postPrayerAzkar;
  final List<Zikr> tasbeeh;
  final List<Zikr> sleepAzkar;
  final List<Zikr> wakeUpAzkar;

  const AzkarModel({
    required this.morningAzkar,
    required this.eveningAzkar,
    required this.postPrayerAzkar,
    required this.tasbeeh,
    required this.sleepAzkar,
    required this.wakeUpAzkar,
  });

  /// Parse from JSON map
  factory AzkarModel.fromJson(Map<String, dynamic> json) {
    List<Zikr> parseMorningAzkar(dynamic data) {
      if (data == null) return [];

      // Flatten if first item is a list
      List items = [];
      if (data is List) {
        for (var item in data) {
          if (item is List) {
            items.addAll(item); // merge inner list
          } else {
            items.add(item);
          }
        }
      }

      // Convert all maps to Zikr
      return items
          .whereType<Map<String, dynamic>>()
          .map<Zikr>((e) => Zikr.fromJson(e))
          .toList();
    }

    return AzkarModel(
      morningAzkar: parseMorningAzkar(json['أذكار الصباح']),
      eveningAzkar:
          (json['أذكار المساء'] as List?)
              ?.map((e) => Zikr.fromJson(e))
              .toList() ??
          [],
      postPrayerAzkar:
          (json['أذكار بعد السلام من الصلاة المفروضة'] as List?)
              ?.map((e) => Zikr.fromJson(e))
              .toList() ??
          [],
      tasbeeh:
          (json['تسابيح'] as List?)?.map((e) => Zikr.fromJson(e)).toList() ??
          [],
      sleepAzkar:
          (json["أذكار النوم"] as List?)
              ?.map((e) => Zikr.fromJson(e))
              .toList() ??
          [],
      wakeUpAzkar:
          (json["أذكار الاستيقاظ"] as List?)
              ?.map((e) => Zikr.fromJson(e))
              .toList() ??
          [],
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'أذكار الصباح': morningAzkar.map((e) => e.toJson()).toList(),
      'أذكار المساء': eveningAzkar.map((e) => e.toJson()).toList(),
      'أذكار بعد السلام من الصلاة المفروضة': postPrayerAzkar
          .map((e) => e.toJson())
          .toList(),
      'تسابيح': tasbeeh.map((e) => e.toJson()).toList(),
      "أذكار النوم": sleepAzkar.map((e) => e.toJson()).toList(),
      "أذكار الاستيقاظ": wakeUpAzkar.map((e) => e.toJson()).toList(),
    };
  }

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

/// Model for a single Zikr (ذكر)
class Zikr extends Equatable {
  final String category;
  final String count;
  final String description;
  final String reference;
  final String content;

  const Zikr({
    required this.category,
    required this.count,
    required this.description,
    required this.reference,
    required this.content,
  });

  /// Factory constructor to parse from JSON
  factory Zikr.fromJson(Map<String, dynamic> json) {
    return Zikr(
      category: json['category'] ?? '',
      count: json['count'] ?? '',
      description: json['description'] ?? '',
      reference: json['reference'] ?? '',
      content: json['content'] ?? '',
    );
  }

  /// Convert back to JSON
  Map<String, dynamic> toJson() {
    return {
      'category': category,
      'count': count,
      'description': description,
      'reference': reference,
      'content': content,
    };
  }

  @override
  List<Object?> get props => [category, count, description, reference, content];
}
