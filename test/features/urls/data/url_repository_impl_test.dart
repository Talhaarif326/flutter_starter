import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:url_shortener_client/core/errors/api_exceptions.dart';
import 'package:url_shortener_client/core/network/api_response.dart';
import 'package:url_shortener_client/core/network/api_result.dart';
import 'package:url_shortener_client/features/urls/data/url_api_service.dart';
import 'package:url_shortener_client/features/urls/data/url_models.dart';
import 'package:url_shortener_client/features/urls/data/url_repository_impl.dart';

class _UrlApiServiceStub implements UrlApiService {
  _UrlApiServiceStub(this.getUrlsResult);

  final Future<ApiResponse<UrlsDataModel>> Function() getUrlsResult;

  @override
  Future<ApiResponse<UrlsDataModel>> getUrls() => getUrlsResult();

  @override
  Future<ApiResponse<ShortenDataModel>> shorten(ShortenRequestModel request) {
    throw UnimplementedError();
  }
}

void main() {
  group('UrlRepositoryImpl.getUrls', () {
    test('maps the backend shortUrl code into the domain entity', () async {
      final repository = UrlRepositoryImpl(
        _UrlApiServiceStub(
          () async => ApiResponse(
            status: 'success',
            statusCode: 200,
            message: 'URLs retrieved',
            data: UrlsDataModel(
              urls: [
                const ShortUrlModel(
                  id: 'mongo-id',
                  originalUrl: 'https://example.com/page',
                  shortUrl: 'abc1234',
                ),
              ],
            ),
          ),
        ),
      );

      final result = await repository.getUrls();

      result.when(
        success: (urls) {
          expect(urls, hasLength(1));
          expect(urls.single.id, 'mongo-id');
          expect(urls.single.shortCode, 'abc1234');
          expect(urls.single.originalUrl, 'https://example.com/page');
        },
        failure: (error) => fail('Unexpected failure: $error'),
      );
    });

    test('treats only the backend empty-list 404 as an empty list', () async {
      final noUrlsRepository = UrlRepositoryImpl(
        _UrlApiServiceStub(
          () async => throw DioException(
            requestOptions: RequestOptions(path: '/urls'),
            type: DioExceptionType.badResponse,
            response: Response(
              requestOptions: RequestOptions(path: '/urls'),
              statusCode: 404,
              data: {'message': 'No URLs found'},
            ),
          ),
        ),
      );

      final emptyResult = await noUrlsRepository.getUrls();
      emptyResult.when(
        success: (urls) => expect(urls, isEmpty),
        failure: (error) => fail('Unexpected failure: $error'),
      );

      final missingRouteRepository = UrlRepositoryImpl(
        _UrlApiServiceStub(
          () async => throw DioException(
            requestOptions: RequestOptions(path: '/urls'),
            type: DioExceptionType.badResponse,
            response: Response(
              requestOptions: RequestOptions(path: '/urls'),
              statusCode: 404,
              data: {'message': 'Route not found'},
            ),
          ),
        ),
      );

      final failure = await missingRouteRepository.getUrls();
      failure.when(
        success: (_) => fail('Expected a route failure'),
        failure: (error) {
          expect(error, isA<NotFoundException>());
          expect(error.message, 'Route not found');
        },
      );
    });
  });
}
