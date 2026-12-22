import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:noki_driver_app/core/api/api_providers.dart';
import 'package:noki_driver_app/core/api/generated/driver_models.generated.dart';
import 'package:noki_driver_app/core/location/background_tracking.dart';
import 'package:noki_driver_app/core/location/gps_publish_policy.dart';
import 'package:noki_driver_app/core/location/gps_publisher.dart';
import 'package:noki_driver_app/core/location/location_repository.dart';
import 'package:noki_driver_app/features/driver_context/driver_context_repository.dart';

import '../../fixtures/fake_driver_api_client.dart';
import '../../fixtures/fake_location_repository.dart';
import '../../fixtures/sample_responses.dart';

const _scope = DriverScope(organizationId: 'org-1', countryCode: 'MA');
const _ride = DriverTrackingContext(scope: _scope, activeRideId: 'ride-1');
const _idle = DriverTrackingContext(scope: _scope, mobilityAvailable: true);
const _notice = BackgroundNotice(title: 't', text: 'x');

(GpsPublisherController, FakeDriverApiClient) _publisher() {
  final client = FakeDriverApiClient();
  final container = ProviderContainer(
    overrides: [
      driverApiClientProvider.overrideWithValue(client),
      locationRepositoryProvider.overrideWithValue(FakeLocationRepository()),
    ],
  );
  addTearDown(container.dispose);
  return (container.read(gpsPublisherControllerProvider), client);
}

void main() {
  test('a map screen focus wins, then hands back to the ambient context', () {
    final (publisher, _) = _publisher();

    publisher.updateContext(_ride);
    publisher.focus(
      const DriverTrackingContext(scope: _scope, activeMissionId: 'm-1'),
    );
    // An ambient refresh must not displace the screen's focus.
    publisher.updateContext(_ride);
    expect(publisher.context.activeMissionId, 'm-1');

    publisher.clearFocus();
    expect(publisher.context.activeRideId, 'ride-1');
    expect(publisher.isStreaming, isTrue);
  });

  test('foreground-only by default, and never restarts while paused', () {
    final (publisher, _) = _publisher();

    publisher.updateContext(_ride);
    publisher.pauseForBackground();
    expect(publisher.isStreaming, isFalse);

    publisher.updateContext(_ride);
    expect(publisher.isStreaming, isFalse);

    publisher.resumeForForeground();
    expect(publisher.isStreaming, isTrue);
  });

  test('background tracking needs both consent and active work', () {
    final (publisher, _) = _publisher();
    publisher.setBackgroundNotice(_notice);

    publisher.updateContext(_idle);
    publisher.pauseForBackground();
    expect(publisher.isStreaming, isFalse);

    publisher.resumeForForeground();
    publisher.updateContext(_ride);
    publisher.pauseForBackground();
    expect(publisher.isStreaming, isTrue);

    publisher.updateContext(_idle);
    expect(publisher.isStreaming, isFalse);
    publisher.stop();
  });

  test('stop forgets everything, including after a resume', () {
    final (publisher, _) = _publisher();

    publisher.updateContext(_ride);
    publisher.stop();
    publisher.resumeForForeground();

    expect(publisher.isStreaming, isFalse);
    expect(publisher.context.isTracked, isFalse);
  });

  test('background tracking stops once the backend reports the ride over', () async {
    final (publisher, client) = _publisher();
    client.mobilityRideByIdResponse = MobilityRideDetailDto.fromJson(
      sampleMobilityRide()..['status'] = 'CANCELLED',
    );
    publisher.setBackgroundNotice(_notice);
    publisher.updateContext(_ride);
    publisher.pauseForBackground();

    await publisher.verifyActiveWork();

    expect(publisher.isStreaming, isFalse);
    expect(publisher.context.isTracked, isFalse);
  });

  group('LocationRepository', () {
    test('serves every consumer from one platform stream, reconfigured to the '
        'most demanding of them', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final requested = <LocationSettings>[];
      var released = 0;
      final repository = LocationRepository(
        source: (settings) {
          requested.add(settings);
          return StreamController<Position>(onCancel: () => released++).stream;
        },
      );

      final map = repository.positionStream(distanceFilterMeters: 5).listen((_) {});
      await pumpEventQueue();
      final publisher = repository
          .positionStream(distanceFilterMeters: 15, background: _notice)
          .listen((_) {});
      await pumpEventQueue();

      expect(requested, hasLength(2));
      expect(released, 1);
      expect(requested.last.distanceFilter, 5);
      expect(
        (requested.last as AndroidSettings).foregroundNotificationConfig,
        isNotNull,
      );

      // Dropping the background consumer removes the foreground service.
      await publisher.cancel();
      await pumpEventQueue();
      expect(requested.last, isNot(isA<AndroidSettings>()));

      await map.cancel();
      await pumpEventQueue();
      expect(released, 3);
    });
  });
}
