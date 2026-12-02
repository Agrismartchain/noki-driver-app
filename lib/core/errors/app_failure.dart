import 'package:dio/dio.dart';

/// Central, transport-agnostic application error model.
///
/// Every repository maps its raw exceptions (Dio, storage, parsing) into one
/// of these so the UI layer never has to interpret an HTTP status code or a
/// platform exception directly.
enum AppFailureType {
  network,
  timeout,
  unauthenticated,
  forbidden,
  notFound,
  validation,
  conflict,
  rateLimited,
  server,
  unknown,
}

class AppFailure implements Exception {
  const AppFailure(
    this.type, {
    this.message,
    this.statusCode,
    this.fieldErrors,
    this.code,
    this.retryAfterSeconds,
  });

  final AppFailureType type;

  /// Backend-provided message when safe to show (never raw stack traces).
  final String? message;
  final int? statusCode;

  /// Field-level validation errors (422), keyed by field name.
  final Map<String, List<String>>? fieldErrors;

  /// The backend's stable machine-readable error code (its JSON body's
  /// `code` field, e.g. `"MFA_CODE_INVALID"`), when present. Several
  /// distinct failures share one [type]/[statusCode] (every MFA failure
  /// below is a 401 `unauthenticated`) but need different handling - an
  /// invalid code lets the driver retry the same challenge, an expired one
  /// does not. Callers that need that distinction switch on [code] instead
  /// of parsing [message].
  final String? code;

  /// DRIVER-AUTH-01 (Phase 30, AUTH-07): advisory seconds-until-retry on a rate-limited (429) response,
  /// when the server could safely determine it. Display-only; never used to decide whether to retry.
  final int? retryAfterSeconds;

  static AppFailure fromDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const AppFailure(AppFailureType.timeout);
      case DioExceptionType.connectionError:
        return const AppFailure(AppFailureType.network);
      case DioExceptionType.cancel:
        return const AppFailure(AppFailureType.unknown, message: 'cancelled');
      case DioExceptionType.badResponse:
        return _fromStatusCode(e.response?.statusCode, e.response?.data);
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
      default:
        return const AppFailure(AppFailureType.network);
    }
  }

  static AppFailure _fromStatusCode(int? statusCode, dynamic data) {
    final message = _extractMessage(data);
    final code = _extractCode(data);
    switch (statusCode) {
      case 401:
        return AppFailure(
          AppFailureType.unauthenticated,
          message: message,
          statusCode: statusCode,
          code: code,
        );
      case 403:
        return AppFailure(
          AppFailureType.forbidden,
          message: message,
          statusCode: statusCode,
          code: code,
        );
      case 404:
        // Deliberately non-enumerating: never distinguish "does not exist"
        // from "not yours to see" in the message shown to the driver.
        return AppFailure(
          AppFailureType.notFound,
          message: message,
          statusCode: statusCode,
          code: code,
        );
      case 409:
        return AppFailure(
          AppFailureType.conflict,
          message: message,
          statusCode: statusCode,
          code: code,
        );
      case 400:
      case 422:
        return AppFailure(
          AppFailureType.validation,
          message: message,
          statusCode: statusCode,
          fieldErrors: _extractFieldErrors(data),
          code: code,
        );
      case 429:
        return AppFailure(
          AppFailureType.rateLimited,
          message: message,
          statusCode: statusCode,
          code: code,
          retryAfterSeconds: _extractRetryAfterSeconds(data),
        );
      default:
        if (statusCode != null && statusCode >= 500) {
          return AppFailure(
            AppFailureType.server,
            message: message,
            statusCode: statusCode,
            code: code,
          );
        }
        return AppFailure(
          AppFailureType.unknown,
          message: message,
          statusCode: statusCode,
          code: code,
        );
    }
  }

  static int? _extractRetryAfterSeconds(dynamic data) {
    if (data is Map && data['retryAfterSeconds'] is int) {
      return data['retryAfterSeconds'] as int;
    }
    return null;
  }

  static String? _extractCode(dynamic data) {
    if (data is Map && data['code'] is String) {
      return data['code'] as String;
    }
    return null;
  }

  static String? _extractMessage(dynamic data) {
    if (data is Map && data['message'] is String) {
      return data['message'] as String;
    }
    if (data is Map && data['message'] is List && data['message'].isNotEmpty) {
      return data['message'].first.toString();
    }
    return null;
  }

  static Map<String, List<String>>? _extractFieldErrors(dynamic data) {
    if (data is Map && data['errors'] is Map) {
      final raw = data['errors'] as Map;
      return raw.map(
        (key, value) => MapEntry(
          key.toString(),
          (value as List).map((e) => e.toString()).toList(),
        ),
      );
    }
    return null;
  }
}
