import 'dart:io';

import 'package:dio/dio.dart';
import 'package:url_shortener_client/core/errors/api_exceptions.dart';

// Translate infrastructure errors into typed failures for repositories and BLoCs.
class ApiExceptionHandler {
  static String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final message = data['message'];
      if (message is String && message.isNotEmpty) {
        return message;
      }
    }
    return null;
  }

  static ApiException handle(dynamic error) {
    if (error is ApiException) {
      return error;
    }

    if (error is DioException) {
      final responseMessage = _extractMessage(error.response?.data);

      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return TimeoutException(responseMessage ?? 'Connection timeout');
        case DioExceptionType.sendTimeout:
          return TimeoutException(responseMessage ?? 'Send timeout');
        case DioExceptionType.receiveTimeout:
          return TimeoutException(responseMessage ?? 'Receive timeout');
        case DioExceptionType.connectionError:
          return NetworkException(responseMessage ?? 'Connection error');
        case DioExceptionType.badResponse:
          return handleStatusCode(
            error.response?.statusCode ?? 500,
            responseMessage ?? error.response?.statusMessage ?? 'Bad response',
          );
        case DioExceptionType.cancel:
          return const UnknownApiException(
            message: 'Request cancelled',
            statusCode: 499,
          );
        case DioExceptionType.unknown:
        default:
          return UnknownApiException(
            message: error.message ?? error.toString(),
            statusCode: error.response?.statusCode ?? 500,
          );
      }
    } else if (error is SocketException) {
      return const NetworkException('Socket error');
    } else if (error is FormatException) {
      return const UnknownApiException(
        message: 'Format Error',
        statusCode: 500,
      );
    } else if (error is TypeError) {
      return const UnknownApiException(message: 'Type Error', statusCode: 500);
    }

    return UnknownApiException(message: error.toString(), statusCode: 500);
  }

  static ApiException handleStatusCode(int statusCode, String message) {
    switch (statusCode) {
      case 400:
        return BadRequestException(message);
      case 401:
        return UnauthorizedException(message);
      case 403:
        return ForbiddenException(message);
      case 404:
        return NotFoundException(message);
      case 408:
        return TimeoutException(message);
      case >= 500:
        return InternalServerErrorException(
          message: message,
          statusCode: statusCode,
        );
      default:
        return UnknownApiException(message: message, statusCode: statusCode);
    }
  }
}
