import 'dart:async';

import 'package:dio/dio.dart';

import '../auth/auth_session_gateway.dart';
import '../config/app_environment.dart';
import '../logging/app_logger.dart';

/// Builds the single [Dio] instance used by the whole app.
///
/// Responsibilities centralized here (see README "HTTP/security"):
/// - base URL + connect/receive/send timeouts from [AppConfig]
/// - Authorization header injection from [AuthSessionGateway]
/// - single-flight 401 refresh: concurrent requests that hit 401 wait for
///   one in-flight refresh instead of each triggering their own
/// - redacted request/response logging in debug builds only
Dio buildDriverApiDio({
  required AppConfig config,
  required AuthSessionGateway sessionGateway,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: config.connectTimeout,
      receiveTimeout: config.receiveTimeout,
      sendTimeout: config.sendTimeout,
      headers: const {'Accept': 'application/json'},
    ),
  );

  dio.interceptors.add(_AuthInterceptor(dio: dio, sessionGateway: sessionGateway));
  dio.interceptors.add(_RedactedLogInterceptor());

  return dio;
}

/// Injects the bearer token and performs a single-flight refresh-and-retry
/// on 401 responses from endpoints that require auth. `/v1/auth/login` and
/// `/v1/auth/refresh` are excluded to avoid recursive refresh loops.
class _AuthInterceptor extends Interceptor {
  _AuthInterceptor({required this.dio, required this.sessionGateway});

  final Dio dio;
  final AuthSessionGateway sessionGateway;

  Future<String?>? _refreshInFlight;

  /// Marks a request already replayed after a refresh, so a second 401 is
  /// returned to the caller instead of looping.
  static const _retriedKey = 'noki.retriedAfterRefresh';

  static const _noAuthPaths = [
    '/v1/auth/login',
    '/v1/auth/refresh',
    // Pre-session MFA challenge endpoints (see core/api/mfa/mfa_models.dart):
    // guarded by the opaque `challengeToken` in the request body, not a
    // bearer token - there is no session yet. Critically, these also need
    // to be exempt from the 401 handling below: an invalid-code or
    // expired-challenge 401 here is a normal, retryable step in the MFA
    // flow, not a session expiry, and must never trigger
    // `sessionGateway.onSessionExpired()` (which would wipe the in-progress
    // MFA challenge state the driver is actively working through).
    '/v1/auth/mfa/challenge/verify',
    '/v1/auth/mfa/challenge/enroll/start',
    '/v1/auth/mfa/challenge/enroll/confirm',
  ];

  bool _isAuthExempt(String path) => _noAuthPaths.any((p) => path.contains(p));

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (!_isAuthExempt(options.path)) {
      final token = await sessionGateway.currentAccessToken();
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final response = err.response;
    final requestPath = err.requestOptions.path;

    if (response?.statusCode == 401 &&
        !_isAuthExempt(requestPath) &&
        err.requestOptions.extra[_retriedKey] != true) {
      _refreshInFlight ??= sessionGateway.refreshAccessToken().whenComplete(() {
        _refreshInFlight = null;
      });
      final String? newToken;
      try {
        newToken = await _refreshInFlight;
      } catch (_) {
        // The refresh could not be completed (no network, server down): keep
        // the session and report a connectivity error for this request.
        handler.next(
          DioException(
            requestOptions: err.requestOptions,
            type: DioExceptionType.connectionError,
          ),
        );
        return;
      }

      if (newToken == null) {
        await sessionGateway.onSessionExpired();
        handler.next(err);
        return;
      }

      final retryOptions = err.requestOptions;
      retryOptions.extra[_retriedKey] = true;
      retryOptions.headers['Authorization'] = 'Bearer $newToken';
      try {
        final retryResponse = await dio.fetch(retryOptions);
        handler.resolve(retryResponse);
        return;
      } on DioException catch (retryError) {
        handler.next(retryError);
        return;
      }
    }

    handler.next(err);
  }
}

class _RedactedLogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.debug(
      'HTTP → ${options.method} ${options.path}',
      data: {'headers': options.headers, 'query': options.queryParameters},
    );
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    AppLogger.debug('HTTP ← ${response.statusCode} ${response.requestOptions.path}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.warning(
      'HTTP ✗ ${err.requestOptions.method} ${err.requestOptions.path} (${err.response?.statusCode ?? err.type})',
    );
    handler.next(err);
  }
}
