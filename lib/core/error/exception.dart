import 'package:dio/dio.dart';
import 'package:vc_task/core/error/error_model.dart';

/// =======================
/// Base Exceptions
/// =======================

class ServerException implements Exception {
  final ErrorModel errorModel;
  ServerException(this.errorModel);
}

class CacheException implements Exception {
  final String errorMessage;
  CacheException({required this.errorMessage});
}

/// =======================
/// Server Exceptions
/// =======================

class BadCertificateException extends ServerException {
  BadCertificateException(super.errorModel);
}

class ConnectionTimeoutException extends ServerException {
  ConnectionTimeoutException(super.errorModel);
}

class BadResponseException extends ServerException {
  BadResponseException(super.errorModel);
}

class ReceiveTimeoutException extends ServerException {
  ReceiveTimeoutException(super.errorModel);
}

class ConnectionErrorException extends ServerException {
  ConnectionErrorException(super.errorModel);
}

class SendTimeoutException extends ServerException {
  SendTimeoutException(super.errorModel);
}

class UnauthorizedException extends ServerException {
  UnauthorizedException(super.errorModel);
}

class ForbiddenException extends ServerException {
  ForbiddenException(super.errorModel);
}

class NotFoundException extends ServerException {
  NotFoundException(super.errorModel);
}

class CofficientException extends ServerException {
  CofficientException(super.errorModel);
}

class CancelException extends ServerException {
  CancelException(super.errorModel);
}

class UnknownException extends ServerException {
  UnknownException(super.errorModel);
}

/// =======================
/// Dio Exception Handler
/// =======================

Never handleDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionError:
      throw ConnectionErrorException(_buildErrorModel(e));

    case DioExceptionType.badCertificate:
      throw BadCertificateException(_buildErrorModel(e));

    case DioExceptionType.connectionTimeout:
      throw ConnectionTimeoutException(_buildErrorModel(e));

    case DioExceptionType.receiveTimeout:
      throw ReceiveTimeoutException(_buildErrorModel(e));

    case DioExceptionType.sendTimeout:
      throw SendTimeoutException(_buildErrorModel(e));

    case DioExceptionType.badResponse:
      switch (e.response?.statusCode) {
        case 400:
          throw BadResponseException(_buildErrorModel(e));
        case 401:
          throw UnauthorizedException(_buildErrorModel(e));
        case 403:
          throw ForbiddenException(_buildErrorModel(e));
        case 404:
          throw NotFoundException(_buildErrorModel(e));
        case 409:
          throw CofficientException(_buildErrorModel(e));
        default:
          throw BadResponseException(_buildErrorModel(e));
      }

    case DioExceptionType.cancel:
      throw CancelException(_buildErrorModel(e));

    case DioExceptionType.unknown:
      throw UnknownException(_buildErrorModel(e));
  }
}

/// =======================
/// Helper
/// =======================

ErrorModel _buildErrorModel(DioException e) {
  if (e.response?.data != null) {
    return ErrorModel.fromJson(e.response!.data);
  }

  return ErrorModel(
    status: e.response?.statusCode ?? 500,
    errorMessage: e.message ?? 'Unexpected error occurred',
  );
}