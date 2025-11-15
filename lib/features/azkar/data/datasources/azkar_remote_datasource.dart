import 'dart:convert';

import 'package:project/core/network/api_constants.dart';
import 'package:project/core/network/api_service/api_service.dart';
import 'package:project/features/azkar/data/models/azkar_model.dart';

abstract class AzkarRemoteDataSource {
  /// Fetch raw azkar model from remote
  Future<AzkarModel> fetchAzkar();
}

class AzkarRemoteDataSourceImpl implements AzkarRemoteDataSource {
  final ApiService apiService;

  AzkarRemoteDataSourceImpl({required this.apiService});

  @override
  Future<AzkarModel> fetchAzkar() async {
    final data = await apiService.get(ApiConstants.azkarUrl);
    if (data == null) {
      throw Exception('No data returned from azkar endpoint');
    }

    if (data is Map<String, dynamic>) {
      return AzkarModel.fromJson(data);
    }

    // If the remote returns a JSON string, try parsing
    if (data is String) {
      final decoded = jsonDecode(data);
      if (decoded is Map<String, dynamic>) {
        return AzkarModel.fromJson(decoded);
      }
    }

    throw Exception('Unexpected azkar response type: ${data.runtimeType}');
  }
}
