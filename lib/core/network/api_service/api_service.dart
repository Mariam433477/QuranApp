import 'package:dio/dio.dart';

part 'api_service_impl.dart';

abstract class ApiService {
  Future get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  });

  Future post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  });

  Future put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  });

  Future delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  });

  /// Uploads files using multipart form data
  Future postMultipart(
    String path, {
    Map<String, dynamic>? data,
    Map<String, List<String>>? files, // Map of field names to file paths
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  });
}
