import 'dart:convert';

import 'package:project/core/network/api_constants.dart';
import 'package:project/core/network/api_service/api_service.dart';
import 'package:project/features/prayer_time/data/models/prayer_model.dart';

abstract class PrayerTimeRemoteDataSource {
  /// Fetch raw prayer time model from remote
  Future<PrayModel> fetchPrayerTime();
}

class PrayerTimeRemoteDataSourceImpl implements PrayerTimeRemoteDataSource {
  final ApiService apiService;

  PrayerTimeRemoteDataSourceImpl({required this.apiService});

  @override
  Future<PrayModel> fetchPrayerTime() async {
    final data = await apiService.get(ApiConstants.prayerTimeUrl);
    if (data == null) {
      throw Exception('No data returned from prayer time endpoint');
    }

    if (data is Map<String, dynamic>) {
      return PrayModel.fromJson(data);
    }

    // If the remote returns a JSON string, try parsing
    if (data is String) {
      final decoded = jsonDecode(data);
      if (decoded is Map<String, dynamic>) {
        return PrayModel.fromJson(decoded);
      }
    }

    throw Exception('Unexpected prayer time response type: ${data.runtimeType}');
  }
}

