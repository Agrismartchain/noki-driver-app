import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import 'background_tracking.dart';
import 'location_permission_state.dart';

typedef PositionSource = Stream<Position> Function(LocationSettings settings);

/// The single place `Geolocator` is called from directly (mandate §7) - no
/// widget or other repository imports `package:geolocator` itself.
class LocationRepository {
  LocationRepository({PositionSource? source})
    : _source = source ?? _geolocatorSource;

  static Stream<Position> _geolocatorSource(LocationSettings settings) =>
      Geolocator.getPositionStream(locationSettings: settings);

  final PositionSource _source;
  final _listeners = <StreamController<Position>, _Requirement>{};
  StreamSubscription<Position>? _sourceSubscription;
  _Requirement? _sourceRequirement;
  Future<void> _reconfiguring = Future<void>.value();

  Future<LocationPermissionState> permissionState() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      return LocationPermissionState.serviceDisabled;
    }
    return _fromPermission(await Geolocator.checkPermission());
  }

  /// Requests foreground ("while in use") permission only. The "always"
  /// permission is never requested: the prepared background mode starts while
  /// the app is visible and relies on a foreground service / indicator.
  Future<LocationPermissionState> requestPermission() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      return LocationPermissionState.serviceDisabled;
    }
    return _fromPermission(await Geolocator.requestPermission());
  }

  Future<Position> currentPosition() {
    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );
  }

  /// A live position stream. [distanceFilterMeters] avoids emitting on every
  /// tiny GPS jitter - see [GpsPublishPolicy] for the cadence this phase
  /// actually uses per driver work state. [background] keeps updates coming
  /// while the app is in the background (opt-in, active work only).
  ///
  /// `geolocator` keeps a single platform stream and silently ignores the
  /// settings of any later subscriber, so every consumer is served from one
  /// subscription here, configured for the most demanding of them.
  Stream<Position> positionStream({
    required int distanceFilterMeters,
    BackgroundNotice? background,
  }) {
    late final StreamController<Position> controller;
    controller = StreamController<Position>(
      onListen: () {
        _listeners[controller] = _Requirement(distanceFilterMeters, background);
        _reconfigure();
      },
      onCancel: () {
        _listeners.remove(controller);
        _reconfigure();
      },
    );
    return controller.stream;
  }

  void _reconfigure() {
    _reconfiguring = _reconfiguring.then((_) async {
      _Requirement? wanted;
      for (final requirement in _listeners.values) {
        wanted = wanted == null ? requirement : wanted.merge(requirement);
      }
      if (wanted == _sourceRequirement) return;
      // The platform stream must be fully released before new settings apply.
      try {
        await _sourceSubscription?.cancel();
      } catch (_) {
        // A failed release must not block every later reconfiguration.
      }
      _sourceSubscription = null;
      _sourceRequirement = wanted;
      if (wanted == null) return;
      try {
        _sourceSubscription = _source(wanted.settings).listen(
          (position) {
            for (final listener in _listeners.keys.toList()) {
              listener.add(position);
            }
          },
          onError: (Object error, StackTrace stack) {
            _sourceRequirement = null;
            _fail(error, stack);
          },
        );
      } catch (error, stack) {
        _sourceRequirement = null;
        _fail(error, stack);
      }
    });
  }

  void _fail(Object error, StackTrace stack) {
    for (final listener in _listeners.keys.toList()) {
      listener.addError(error, stack);
    }
  }

  Future<bool> openAppSettings() => Geolocator.openAppSettings();

  Future<bool> openLocationSettings() => Geolocator.openLocationSettings();

  LocationPermissionState _fromPermission(LocationPermission permission) {
    switch (permission) {
      case LocationPermission.always:
      case LocationPermission.whileInUse:
        return LocationPermissionState.granted;
      case LocationPermission.deniedForever:
        return LocationPermissionState.deniedForever;
      case LocationPermission.denied:
      case LocationPermission.unableToDetermine:
        return LocationPermissionState.deniedOnce;
    }
  }
}

@immutable
class _Requirement {
  const _Requirement(this.distanceFilterMeters, this.background);

  final int distanceFilterMeters;
  final BackgroundNotice? background;

  _Requirement merge(_Requirement other) => _Requirement(
    distanceFilterMeters < other.distanceFilterMeters
        ? distanceFilterMeters
        : other.distanceFilterMeters,
    background ?? other.background,
  );

  LocationSettings get settings {
    final notice = background;
    if (notice != null && defaultTargetPlatform == TargetPlatform.android) {
      return AndroidSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: distanceFilterMeters,
        intervalDuration: const Duration(seconds: 10),
        foregroundNotificationConfig: ForegroundNotificationConfig(
          notificationTitle: notice.title,
          notificationText: notice.text,
          setOngoing: true,
        ),
      );
    }
    if (notice != null && defaultTargetPlatform == TargetPlatform.iOS) {
      return AppleSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: distanceFilterMeters,
        activityType: ActivityType.automotiveNavigation,
        allowBackgroundLocationUpdates: true,
        showBackgroundLocationIndicator: true,
        pauseLocationUpdatesAutomatically: false,
      );
    }
    return LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: distanceFilterMeters,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is _Requirement &&
      other.distanceFilterMeters == distanceFilterMeters &&
      other.background == background;

  @override
  int get hashCode => Object.hash(distanceFilterMeters, background);
}

final locationRepositoryProvider = Provider<LocationRepository>(
  (ref) => LocationRepository(),
);

final locationPermissionStateProvider =
    FutureProvider.autoDispose<LocationPermissionState>(
      (ref) => ref.watch(locationRepositoryProvider).permissionState(),
    );
