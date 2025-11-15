part of 'api_service.dart';

final class ApiServiceImpl implements ApiService {
  final Dio _dio;

  ApiServiceImpl({
    required Dio dio,
  }) : _dio = dio;

  @override
  Future get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      throw Exception('HTTP GET request failed: ${e.message}');
    }
  }

  @override
  Future post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
      );

      return response.data;
    } on DioException catch (e) {
      throw Exception('HTTP POST request failed: ${e.message}');
    }
  }

  @override
  Future put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
      );

      return response.data;
    } on DioException catch (e) {
      throw Exception('HTTP PUT request failed: ${e.message}');
    }
  }

  @override
  Future delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
      );

      return response.data;
    } on DioException catch (e) {
      throw Exception('HTTP DELETE request failed: ${e.message}');
    }
  }

  @override
  Future postMultipart(
    String path, {
    Map<String, dynamic>? data,
    Map<String, List<String>>? files,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    try {
      final formData = FormData();

      // Add regular data fields
      if (data != null) {
        data.forEach((key, value) {
          formData.fields.add(MapEntry(key, value.toString()));
        });
      }

      // Add file fields
      if (files != null) {
        for (final entry in files.entries) {
          final fieldName = entry.key;
          final filePaths = entry.value;

          for (final filePath in filePaths) {
            final file = await MultipartFile.fromFile(
              filePath,
              filename: filePath.split(RegExp(r'[/\\]')).last,
            );
            formData.files.add(MapEntry(fieldName, file));
          }
        }
      }

      final response = await _dio.post(
        path,
        data: formData,
        queryParameters: queryParameters,
      );

      return response.data;
    } on DioException catch (e) {
      throw Exception('HTTP POST multipart request failed: ${e.message}');
    }
  }
}
