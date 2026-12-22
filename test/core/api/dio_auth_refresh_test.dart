import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:noki_driver_app/core/api/dio_client_factory.dart';
import 'package:noki_driver_app/core/auth/auth_session_gateway.dart';
import 'package:noki_driver_app/core/config/app_environment.dart';
import 'package:noki_driver_app/core/errors/app_failure.dart';

class _Gateway implements AuthSessionGateway {
  _Gateway(this.refresh);

  final Future<String?> Function() refresh;
  int refreshCount = 0;
  bool expired = false;

  @override
  Future<String?> currentAccessToken() async => 'old';

  @override
  Future<String?> refreshAccessToken() {
    refreshCount++;
    return refresh();
  }

  @override
  Future<void> onSessionExpired() async => expired = true;
}

/// Answers 401 to every request, whatever the token.
class _Always401 implements HttpClientAdapter {
  int requests = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests++;
    return ResponseBody.fromString(
      jsonEncode({'message': 'unauthorized'}),
      401,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Future<(AppFailure, _Always401)> _call(_Gateway gateway) async {
  final dio = buildDriverApiDio(
    config: AppConfig.fromValues(
      envRaw: 'development',
      apiBaseUrlRaw: 'http://127.0.0.1:9',
    ),
    sessionGateway: gateway,
  );
  final adapter = _Always401();
  dio.httpClientAdapter = adapter;
  try {
    await dio.get<dynamic>('/v1/driver/context');
    fail('expected a failure');
  } on DioException catch (error) {
    return (AppFailure.fromDioException(error), adapter);
  }
}

void main() {
  test('a refresh that cannot reach the server keeps the session', () async {
    final gateway = _Gateway(
      () async => throw const AppFailure(AppFailureType.network),
    );

    final (failure, _) = await _call(gateway);

    expect(failure.type, AppFailureType.network);
    expect(gateway.expired, isFalse);
  });

  test('a rejected refresh ends the session', () async {
    final gateway = _Gateway(() async => null);

    final (failure, _) = await _call(gateway);

    expect(failure.type, AppFailureType.unauthenticated);
    expect(gateway.expired, isTrue);
  });

  test('a second 401 after a successful refresh is not replayed again', () async {
    final gateway = _Gateway(() async => 'new');

    final (failure, adapter) = await _call(gateway);

    expect(failure.type, AppFailureType.unauthenticated);
    expect(adapter.requests, 2);
    expect(gateway.refreshCount, 1);
  });
}
