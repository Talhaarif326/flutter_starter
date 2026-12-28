import 'package:url_shortener_client/core/network/api_result.dart';
import 'package:url_shortener_client/features/urls/domain/url_entity.dart';

abstract interface class UrlRepository {
  Future<ApiResult<ShortUrlEntity>> shorten(String originalUrl);

  Future<ApiResult<List<ShortUrlEntity>>> getUrls();
}
