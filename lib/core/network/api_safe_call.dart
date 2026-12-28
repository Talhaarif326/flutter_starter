import 'package:dio/dio.dart';
import 'package:url_shortener_client/core/errors/api_exception_handler.dart';
import 'package:url_shortener_client/core/errors/api_exceptions.dart';
import 'package:url_shortener_client/core/network/api_result.dart';

// Execute a data-layer operation and convert exceptions into ApiResult.
Future<ApiResult<T>> apiSafeCall<T>(Future<T> Function() apiCall) async {
  try {
    final data = await apiCall();
    return ApiResult.success(data);
  } on DioException catch (error) {
    return ApiResult.failure(ApiExceptionHandler.handle(error));
  } on ApiException catch (error) {
    return ApiResult.failure(error);
  } catch (error) {
    return ApiResult.failure(ApiExceptionHandler.handle(error));
  }
}
