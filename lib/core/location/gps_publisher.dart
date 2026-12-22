import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../features/driver_context/driver_context_repository.dart';
import '../api/api_providers.dart';
import '../api/generated/driver_models.generated.dart';
import '../errors/app_failure.dart';
import 'background_tracking.dart';
import 'gps_publish_policy.dart';
import 'location_repository.dart';

/// GPS publisher (mandate §8-10). One live position stream, restarted only
/// when the cadence changes, stopped entirely when the driver isn't tracked.
/// Publish failures are swallowed - a flaky network must never surface as a
/// blocking error to a driver mid-delivery; the next successful ping simply
/// catches state up.
///
/// Two inputs decide what is tracked: the *ambient* context, derived from the
/// backend state by `TrackingCoordinator`, and an optional *focus* set by an
/// open map screen, which wins while it lasts.
///
/// Foreground-only unless a [BackgroundNotice] has been set (opt-in build,
/// driver consent) and a ride or delivery is active - see
/// docs/BACKGROUND_GPS.md.
class GpsPublisherController {
  GpsPublisherController(this._ref);

  /// How often active work is re-checked with the backend while backgrounded,
  /// since no screen is there to notice it ended.
  static const backgroundCheckInterval = Duration(seconds: 60);

  final Ref _ref;
  StreamSubscription<Position>? _subscription;
  Timer? _backgroundCheck;
  DateTime? _lastPublishedAt;
  int? _activeDistanceFilterMeters;
  BackgroundNotice? _activeNotice;
  BackgroundNotice? _notice;
  bool _paused = false;
  DriverTrackingContext _ambient = DriverTrackingContext.offline;
  DriverTrackingContext? _focus;

  /// Overridable clock, test-only - mirrors `NavigationRouteController.nowFn`.
  /// Lets the cadence floor in [GpsPublishPolicy.shouldPublish] be exercised
  /// deterministically (e.g. proving `resumeForForeground` really
  /// re-publishes) without a real-time wait in a unit test.
  @visibleForTesting
  DateTime Function() nowFn = DateTime.now;

  DriverTrackingContext get context => _focus ?? _ambient;

  bool get isStreaming => _subscription != null;

  bool get _backgroundEligible => _notice != null && context.hasActiveWork;

  void updateContext(DriverTrackingContext context) {
    _ambient = context;
    _sync();
  }

  void focus(DriverTrackingContext context) {
    _focus = context;
    _sync();
  }

  void clearFocus() {
    _focus = null;
    _sync();
  }

  void setBackgroundNotice(BackgroundNotice? notice) {
    _notice = notice;
    _sync();
  }

  /// Forgets everything - logout, session expiry, leaving the signed-in shell.
  void stop() {
    _ambient = DriverTrackingContext.offline;
    _focus = null;
    _notice = null;
    _lastPublishedAt = null;
    _stopStream();
  }

  void pauseForBackground() {
    _paused = true;
    if (_backgroundEligible && _subscription != null && _activeNotice != null) {
      _backgroundCheck ??= Timer.periodic(
        backgroundCheckInterval,
        (_) => verifyActiveWork(),
      );
    } else {
      _stopStream();
    }
  }

  /// Called on returning to foreground - re-evaluates the current context.
  void resumeForForeground() {
    _paused = false;
    _backgroundCheck?.cancel();
    _backgroundCheck = null;
    _sync();
  }

  void _sync() {
    final cadence = GpsPublishPolicy.cadenceFor(context);
    if (cadence == null) {
      _stopStream();
      return;
    }
    if (_paused) {
      // Never start a stream from the background; only keep or stop one.
      if (!_backgroundEligible) _stopStream();
      return;
    }
    final notice = _backgroundEligible ? _notice : null;
    if (_subscription == null ||
        _activeDistanceFilterMeters != cadence.distanceFilterMeters ||
        _activeNotice != notice) {
      _restartStream(cadence.distanceFilterMeters, notice);
    }
  }

  void _restartStream(int distanceFilterMeters, BackgroundNotice? notice) {
    _subscription?.cancel();
    _activeDistanceFilterMeters = distanceFilterMeters;
    _activeNotice = notice;
    _subscription = _ref
        .read(locationRepositoryProvider)
        .positionStream(
          distanceFilterMeters: distanceFilterMeters,
          background: notice,
        )
        .listen(
          _onPosition,
          // Permission revoked or GPS switched off: drop the stream so the
          // next context update or resume starts a fresh one.
          onError: (Object _, StackTrace _) => _stopStream(),
        );
  }

  void _stopStream() {
    _backgroundCheck?.cancel();
    _backgroundCheck = null;
    _subscription?.cancel();
    _subscription = null;
    _activeDistanceFilterMeters = null;
    _activeNotice = null;
  }

  /// Stops tracking once the backend says the work is over or no longer the
  /// driver's. A network failure changes nothing: the next check retries.
  @visibleForTesting
  Future<void> verifyActiveWork() async {
    final checked = context;
    if (!checked.hasActiveWork) return;
    final client = _ref.read(driverApiClientProvider);
    var over = false;
    try {
      final rideId = checked.activeRideId;
      if (rideId != null) {
        final ride = await client.mobilityRideById(rideId);
        over =
            ride.status == MobilityRideDetailDtoStatus.completed ||
            ride.status == MobilityRideDetailDtoStatus.cancelled;
      } else {
        final mission = await client.getOwnMission(checked.activeMissionId!);
        over =
            mission.status == DriverMissionResponseDtoStatus.delivered ||
            mission.status == DriverMissionResponseDtoStatus.failed ||
            mission.status == DriverMissionResponseDtoStatus.cancelled;
      }
    } on AppFailure catch (failure) {
      over =
          failure.type == AppFailureType.unauthenticated ||
          failure.type == AppFailureType.forbidden ||
          failure.type == AppFailureType.notFound;
    } catch (_) {
      return;
    }
    if (over && _paused && identical(context, checked)) stop();
  }

  Future<void> _onPosition(Position position) async {
    final cadence = GpsPublishPolicy.cadenceFor(context);
    if (cadence == null) return;
    final now = nowFn();
    if (!GpsPublishPolicy.shouldPublish(
      cadence: cadence,
      lastPublishedAt: _lastPublishedAt,
      now: now,
    )) {
      return;
    }
    _lastPublishedAt = now;

    final client = _ref.read(driverApiClientProvider);
    final ctx = context;
    final recordedAt = now.toUtc().toIso8601String();

    try {
      if (ctx.activeRideId != null) {
        await client.submitMobilityLocation(
          _mobilityPoint(position, recordedAt, rideId: ctx.activeRideId),
        );
      } else if (ctx.activeMissionId != null) {
        if (ctx.scope != null) {
          await client.submitDeliveryLocation(
            _deliveryPayload(
              position,
              recordedAt,
              ctx.scope!,
              shipmentId: ctx.activeMissionId,
            ),
          );
        }
      } else {
        if (ctx.mobilityAvailable) {
          await client.submitMobilityLocation(
            _mobilityPoint(position, recordedAt, rideId: null),
          );
        }
        if (ctx.deliveryAvailable && ctx.scope != null) {
          await client.submitDeliveryLocation(
            _deliveryPayload(
              position,
              recordedAt,
              ctx.scope!,
              shipmentId: null,
            ),
          );
        }
      }
    } catch (_) {
      // Best-effort publish - see class doc.
    }
  }

  SubmitMobilityLocationDto _mobilityPoint(
    Position position,
    String recordedAt, {
    String? rideId,
  }) {
    return SubmitMobilityLocationDto(
      latitude: position.latitude,
      longitude: position.longitude,
      accuracyMeters: position.accuracy,
      headingDegrees: position.heading,
      speedKph: position.speed * 3.6,
      recordedAt: recordedAt,
      rideId: rideId,
    );
  }

  SubmitDeliveryLocationDto _deliveryPayload(
    Position position,
    String recordedAt,
    DriverScope scope, {
    String? shipmentId,
  }) {
    return SubmitDeliveryLocationDto(
      organizationId: scope.organizationId,
      countryCode: scope.countryCode,
      points: [
        DeliveryLocationPointInputDto(
          latitude: position.latitude,
          longitude: position.longitude,
          accuracyMeters: position.accuracy,
          headingDegrees: position.heading,
          speedKph: position.speed * 3.6,
          recordedAt: recordedAt,
          shipmentId: shipmentId,
        ),
      ],
    );
  }

  void dispose() => stop();
}

final gpsPublisherControllerProvider = Provider<GpsPublisherController>((ref) {
  final controller = GpsPublisherController(ref);
  ref.onDispose(controller.dispose);
  return controller;
});
