import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:url_shortener_client/core/network/api_result.dart';
import 'package:url_shortener_client/core/network/dio_client.dart';
import 'package:url_shortener_client/core/storage/token_storage_service.dart';
import 'package:url_shortener_client/features/urls/data/url_api_service.dart';

class _EmptyTokenStorage extends Fake implements TokenStorageService {
  @override
  Future<ApiResult<String?>> getAccessToken() async =>
      const ApiResult.success(null);
}

class _CapturingAdapter implements HttpClientAdapter {
  Uri? lastUri;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastUri = options.uri;
    return ResponseBody.fromString(
      jsonEncode({
        'status': 'success',
        'statusCode': 200,
        'message': 'URLs retrieved',
        'data': {'urls': []},
      }),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('Retrofit requests preserve the configured /api/v1 prefix', () async {
    final client = DioClient(
      tokenStorageService: _EmptyTokenStorage(),
      baseUrl: 'https://api.example.com/api/v1/',
    );
    final adapter = _CapturingAdapter();
    client.dio.httpClientAdapter = adapter;

    await UrlApiService(client.dio).getUrls();

    expect(adapter.lastUri?.path, '/api/v1/urls');
  });
}
