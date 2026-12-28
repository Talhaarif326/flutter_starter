import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:url_shortener_client/core/errors/api_exceptions.dart';

part 'api_result.freezed.dart';

// Unified repository return type separating typed success data from ApiException failures.
@freezed
sealed class ApiResult<T> with _$ApiResult<T> {
  const factory ApiResult.success(T data) = ApiSuccess<T>;
  const factory ApiResult.failure(ApiException error) = ApiFailure<T>;
}
