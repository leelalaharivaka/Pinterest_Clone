import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';

class ApiClient {
  final Dio _dio;

  ApiClient()
      : _dio = Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            connectTimeout: const Duration(milliseconds: ApiConstants.connectTimeout),
            receiveTimeout: const Duration(milliseconds: ApiConstants.receiveTimeout),
            headers: {
              'Authorization': ApiConstants.pexelsApiKey,
              'Content-Type': 'application/json',
            },
          ),
        ) {
    _dio.interceptors.add(LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: false,
      responseHeader: false,
      responseBody: false, // Keep false to avoid cluttering logs
      error: true,
    ));
  }

  Dio get client => _dio;
}
