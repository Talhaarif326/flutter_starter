import 'dart:io';

import 'package:dio/dio.dart';
import 'package:url_shortener_client/core/errors/api_exception_handler.dart';
import 'package:url_shortener_client/core/errors/api_exceptions.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ApiExceptionHandler', () {
    test('maps timeout DioException to TimeoutException', () {
      final error = DioException(
        requestOptions: RequestOptions(),
        type: DioExceptionType.receiveTimeout,
      );

      final result = ApiExceptionHandler.handle(error);

      expect(result, isA<TimeoutException>());
      expect(result.statusCode, 408);
    });

    test('maps connectionError DioException to NetworkException', () {
      final error = DioException(
        requestOptions: RequestOptions(),
        type: DioExceptionType.connectionError,
      );

      final result = ApiExceptionHandler.handle(error);

      expect(result, isA<NetworkException>());
    });

    test('maps badResponse status codes and extracts JSON message', () {
      final options = RequestOptions();
      final badRequest = DioException(
        requestOptions: options,
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: options,
          statusCode: 400,
          data: {'message': 'Validation failed'},
        ),
      );
      final unauthorized = DioException(
        requestOptions: options,
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: options,
          statusCode: 401,
          data: {'message': 'Invalid token'},
        ),
      );
      final forbidden = DioException(
        requestOptions: options,
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: options,
          statusCode: 403,
          data: {'message': 'Admin only'},
        ),
      );
      final notFound = DioException(
        requestOptions: options,
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: options,
          statusCode: 404,
          data: 'Plain text 404 body',
        ),
      );

      expect(
        ApiExceptionHandler.handle(badRequest),
        isA<BadRequestException>(),
      );
      expect(
        ApiExceptionHandler.handle(badRequest).message,
        'Validation failed',
      );
      expect(
        ApiExceptionHandler.handle(unauthorized),
        isA<UnauthorizedException>(),
      );
      expect(ApiExceptionHandler.handle(forbidden), isA<ForbiddenException>());
      expect(ApiExceptionHandler.handle(notFound), isA<NotFoundException>());
    });

    test('preserves already-typed ApiException instances', () {
      const original = UnknownApiException(
        statusCode: 422,
        message: 'Unprocessable entity',
      );

      final handled = ApiExceptionHandler.handle(original);

      expect(handled, same(original));
      expect(handled.statusCode, 422);
    });

    test('maps SocketException and FormatException', () {
      expect(
        ApiExceptionHandler.handle(const SocketException('offline')),
        isA<NetworkException>(),
      );
      expect(
        ApiExceptionHandler.handle(const FormatException('bad json')),
        isA<UnknownApiException>(),
      );
    });
  });
}
