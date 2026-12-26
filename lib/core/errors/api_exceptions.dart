// Base failure type carried by ApiResult.failure across data, domain, and presentation.
sealed class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException({required this.message, this.statusCode});

  @override
  String toString() => message;
}

class NetworkException extends ApiException {
  const NetworkException([
    String message = 'No internet connection. Please check your network.',
  ]) : super(message: message);
}

class TimeoutException extends ApiException {
  const TimeoutException([
    String message = 'Connection timed out. Please try again.',
  ]) : super(message: message, statusCode: 408);
}

class UnauthorizedException extends ApiException {
  const UnauthorizedException([
    String message = 'Session expired. Please log in again.',
  ]) : super(message: message, statusCode: 401);
}

class ForbiddenException extends ApiException {
  const ForbiddenException([
    String message = 'You do not have permission to access this resource.',
  ]) : super(message: message, statusCode: 403);
}

class NotFoundException extends ApiException {
  const NotFoundException([
    String message = 'The requested resource was not found.',
  ]) : super(message: message, statusCode: 404);
}

class ServerException extends ApiException {
  const ServerException([
    String message = 'Something went wrong on our end. Try again later.',
    int? statusCode = 500,
  ]) : super(message: message, statusCode: statusCode);
}

class UnknownApiException extends ApiException {
  const UnknownApiException({required int statusCode, required super.message})
    : super(statusCode: statusCode);
}

class BadRequestException extends ApiException {
  const BadRequestException([String message = 'Bad request'])
    : super(message: message, statusCode: 400);
}

class InternalServerErrorException extends ApiException {
  const InternalServerErrorException({
    required super.message,
    super.statusCode = 500,
  });
}
