import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:url_shortener_client/core/errors/api_exceptions.dart';
import 'package:url_shortener_client/core/network/api_result.dart';
import 'package:url_shortener_client/core/network/api_safe_call.dart';
import 'package:url_shortener_client/core/network/dio_client.dart';
import 'package:url_shortener_client/core/storage/token_storage_service.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeTokenStorageService extends Fake implements TokenStorageService {
  _FakeTokenStorageService(this.tokenResult);

  final ApiResult<String?> tokenResult;

  @override
  Future<ApiResult<String?>> getAccessToken() async => tokenResult;
}

class _CapturingHttpAdapter implements HttpClientAdapter {
  RequestOptions? lastOptions;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastOptions = options;
    return ResponseBody.fromString(
      jsonEncode({'status': 'success', 'statusCode': 200, 'message': 'ok'}),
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
  group('apiSafeCall', () {
    test('wraps successful return value in ApiSuccess', () async {
      final result = await apiSafeCall(() async => 'hello');

      expect(result, isA<ApiSuccess<String>>());
      result.when(
        success: (data) => expect(data, 'hello'),
        failure: (err) => fail('Unexpected failure: $err'),
      );
    });

    test('preserves thrown ApiException and its statusCode', () async {
      final result = await apiSafeCall<String>(
        () async => throw const UnknownApiException(
          statusCode: 404,
          message: 'No items returned',
        ),
      );

      expect(result, isA<ApiFailure<String>>());
      result.when(
        success: (_) => fail('Expected failure'),
        failure: (err) {
          expect(err, isA<UnknownApiException>());
          expect(err.statusCode, 404);
          expect(err.message, 'No items returned');
        },
      );
    });

    test('maps DioException into typed ApiFailure', () async {
      final result = await apiSafeCall<String>(
        () async => throw DioException(
          requestOptions: RequestOptions(),
          type: DioExceptionType.connectionTimeout,
        ),
      );

      result.when(
        success: (_) => fail('Expected failure'),
        failure: (err) => expect(err, isA<TimeoutException>()),
      );
    });
  });

  group('DioClient', () {
    test('attaches Bearer token from TokenStorageService', () async {
      final adapter = _CapturingHttpAdapter();
      final client = DioClient(
        tokenStorageService: _FakeTokenStorageService(
          const ApiResult.success('secret-jwt'),
        ),
        baseUrl: 'https://api.example.com/api/v1',
      );
      client.dio.httpClientAdapter = adapter;

      await client.dio.get('/ping');

      expect(
        adapter.lastOptions?.headers['Authorization'],
        'Bearer secret-jwt',
      );
    });

    test('omits Authorization header when no token is stored', () async {
      final adapter = _CapturingHttpAdapter();
      final client = DioClient(
        tokenStorageService: _FakeTokenStorageService(
          const ApiResult.success(null),
        ),
        baseUrl: 'https://api.example.com/api/v1',
      );
      client.dio.httpClientAdapter = adapter;

      await client.dio.get('/ping');

      expect(
        adapter.lastOptions?.headers.containsKey('Authorization'),
        isFalse,
      );
    });
  });
}
