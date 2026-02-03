import 'package:dio/dio.dart';
import 'url_service.dart';

class HttpService {
  // Singleton instance
  static final HttpService _instance = HttpService._internal();
  factory HttpService() => _instance;

  late final Dio _dio;

  HttpService._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: UrlService.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ),
    );
  }

  Future<Response> get(String endpoint, {Map<String, dynamic>? headers}) async {
    try {
      return await _dio.get(endpoint, options: Options(headers: headers));
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> post(
    String endpoint,
    dynamic data, {
    Map<String, dynamic>? headers,
  }) async {
    try {
      return await _dio.post(
        endpoint,
        data: data,
        options: Options(headers: headers),
      );
    } catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
          return Exception('Connection Timeout');
        case DioExceptionType.badResponse:
          return Exception(
            'Received invalid status code: ${error.response?.statusCode}',
          );
        case DioExceptionType.unknown:
          return Exception('No Internet Connection');
        default:
          return Exception('Unexpected error occurred');
      }
    } else {
      return Exception('Unexpected error occurred');
    }
  }
}
