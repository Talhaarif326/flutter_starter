import 'package:dio/dio.dart';
import 'package:url_shortener_client/core/errors/api_exceptions.dart';
import 'package:url_shortener_client/core/network/api_result.dart';
import 'package:url_shortener_client/core/network/api_safe_call.dart';
import 'package:url_shortener_client/features/urls/data/url_api_service.dart';
import 'package:url_shortener_client/features/urls/data/url_models.dart';
import 'package:url_shortener_client/features/urls/domain/url_entity.dart';
import 'package:url_shortener_client/features/urls/domain/url_repository.dart';

class UrlRepositoryImpl implements UrlRepository {
  UrlRepositoryImpl(this._apiService);

  final UrlApiService _apiService;

  @override
  Future<ApiResult<ShortUrlEntity>> shorten(String originalUrl) {
    return apiSafeCall(() async {
      final response = await _apiService.shorten(
        ShortenRequestModel(originalUrl: originalUrl),
      );
      final data = response.data;
      if (response.status != 'success' || data == null) {
        throw UnknownApiException(
          message: response.message,
          statusCode: response.statusCode,
        );
      }
      return ShortUrlEntity(
        originalUrl: data.originalUrl,
        shortCode: data.urlSlug,
      );
    });
  }

  @override
  Future<ApiResult<List<ShortUrlEntity>>> getUrls() {
    return apiSafeCall(() async {
      try {
        final response = await _apiService.getUrls();
        final data = response.data;
        if (response.status != 'success' || data == null) {
          throw UnknownApiException(
            message: response.message,
            statusCode: response.statusCode,
          );
        }
        return data.urls.map(_toEntity).toList(growable: false);
      } on DioException catch (error) {
        final body = error.response?.data;
        if (error.response?.statusCode == 404 &&
            body is Map<String, dynamic> &&
            body['message'] == 'No URLs found') {
          return const <ShortUrlEntity>[];
        }
        rethrow;
      }
    });
  }

  ShortUrlEntity _toEntity(ShortUrlModel model) {
    return ShortUrlEntity(
      id: model.id,
      originalUrl: model.originalUrl,
      shortCode: model.shortUrl,
    );
  }
}
