import 'package:dio/dio.dart';
import 'package:url_shortener_client/core/constants/app_constants.dart';
import 'package:url_shortener_client/core/network/api_result.dart';
import 'package:url_shortener_client/core/storage/token_storage_service.dart';

// Configure the shared Dio client consumed by Retrofit data sources.
class DioClient {
  late final Dio dio;

  DioClient({
    required TokenStorageService tokenStorageService,
    String? baseUrl,
  }) {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl ?? AppConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 75),
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final response = await tokenStorageService.getAccessToken();
          response.when(
            success: (token) {
              if (token != null && token.isNotEmpty) {
                options.headers['Authorization'] = 'Bearer $token';
              }
              handler.next(options);
            },
            failure: (error) {
              handler.reject(
                DioException(requestOptions: options, error: error),
              );
            },
          );
        },
        onError: (error, handler) {
          handler.next(error);
        },
      ),
    );
  }
}
