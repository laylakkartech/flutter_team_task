abstract class AppException implements Exception {
  final String message;
  final int? statusCode;

  const AppException({required this.message, this.statusCode});

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  const NetworkException({super.message = 'No internet connection.'});
}

class ApiTimeoutException extends AppException {
  const ApiTimeoutException({super.message = 'The request timed out.'});
}

class BadRequestException extends AppException {
  const BadRequestException({
    super.message = 'Invalid request.',
    super.statusCode = 400,
  });
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({
    super.message = 'Unauthorized. Please log in again.',
    super.statusCode = 401,
  });
}

class ForbiddenException extends AppException {
  const ForbiddenException({
    super.message = 'You do not have permission to access this resource.',
    super.statusCode = 403,
  });
}

class NotFoundException extends AppException {
  const NotFoundException({
    super.message = 'Requested resource was not found.',
    super.statusCode = 404,
  });
}

class ConflictException extends AppException {
  const ConflictException({
    super.message = 'A conflict occurred.',
    super.statusCode = 409,
  });
}

class ValidationException extends AppException {
  const ValidationException({
    super.message = 'Validation failed.',
    super.statusCode = 422,
  });
}

class ServerException extends AppException {
  const ServerException({
    super.message = 'Server error. Please try again later.',
    super.statusCode = 500,
  });
}

class ParsingException extends AppException {
  const ParsingException({
    super.message = 'Failed to process server response.',
  });
}

class UnknownException extends AppException {
  const UnknownException({
    super.message = 'Something went wrong.',
    super.statusCode,
  });
}
