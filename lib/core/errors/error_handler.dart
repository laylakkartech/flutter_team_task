import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'app_exception.dart';

class ErrorHandler {
  ErrorHandler._();

  static AppException handle(Object error) {
    if (error is AppException) {
      return error;
    }

    if (error is SocketException ||
        error is http.ClientException ||
        error is HttpException) {
      return const NetworkException();
    }

    if (error is TimeoutException) {
      return const ApiTimeoutException();
    }

    if (error is FormatException) {
      return const ParsingException();
    }

    return const UnknownException();
  }

  static AppException fromResponse(http.Response response) {
    final statusCode = response.statusCode;
    final message = _extractMessage(response.body);

    switch (statusCode) {
      case 400:
        return BadRequestException(message: message ?? 'Invalid request.');

      case 401:
        return UnauthorizedException(
          message: message ?? 'Unauthorized. Please log in again.',
        );

      case 403:
        return ForbiddenException(
          message:
              message ?? 'You do not have permission to access this resource.',
        );

      case 404:
        return NotFoundException(
          message: message ?? 'Requested resource was not found.',
        );

      case 409:
        return ConflictException(message: message ?? 'A conflict occurred.');

      case 422:
        return ValidationException(message: message ?? 'Validation failed.');

      default:
        if (statusCode >= 500) {
          return ServerException(
            message: message ?? 'Server error. Please try again later.',
            statusCode: statusCode,
          );
        }

        return UnknownException(
          message: message ?? 'Unknown status code: $statusCode',
          statusCode: statusCode,
        );
    }
  }

  static String? _extractMessage(String body) {
    if (body.trim().isEmpty) {
      return null;
    }

    try {
      final decoded = jsonDecode(body);

      if (decoded is Map<String, dynamic>) {
        final message =
            decoded['message'] ?? decoded['error'] ?? decoded['errors'];

        if (message is String && message.trim().isNotEmpty) {
          return message;
        }

        if (message is Map || message is List) {
          return message.toString();
        }
      }

      if (decoded is String && decoded.trim().isNotEmpty) {
        return decoded;
      }
    } on FormatException {
      return null;
    }

    return null;
  }
}
