import 'package:dio/dio.dart';
import 'package:url_shortener_client/core/network/api_response.dart';
import 'package:url_shortener_client/features/urls/data/url_models.dart';
import 'package:retrofit/retrofit.dart';

part 'url_api_service.g.dart';

@RestApi()
abstract class UrlApiService {
  factory UrlApiService(Dio dio, {String? baseUrl}) = _UrlApiService;

  @POST('/urls/shorten')
  Future<ApiResponse<ShortenDataModel>> shorten(
    @Body() ShortenRequestModel request,
  );

  @GET('/urls')
  Future<ApiResponse<UrlsDataModel>> getUrls();
}
