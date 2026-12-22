import '../../features/driver_context/driver_context_repository.dart';

/// What the driver is doing right now, as far as GPS publishing cares. Built
/// from backend state by `TrackingCoordinator`; an open map screen can focus
/// the publisher on its own mission or ride (mandate §8/§34).
class DriverTrackingContext {
  const DriverTrackingContext({
    this.scope,
    this.deliveryAvailable = false,
    this.mobilityAvailable = false,
    this.activeMissionId,
    this.activeRideId,
  });

  /// Driver is not tracked at all: offline, or signed out.
  static const offline = DriverTrackingContext();

  final DriverScope? scope;
  final bool deliveryAvailable;
  final bool mobilityAvailable;
  final String? activeMissionId;
  final String? activeRideId;

  bool get hasActiveWork => activeMissionId != null || activeRideId != null;
  bool get isTracked => hasActiveWork || deliveryAvailable || mobilityAvailable;
}

class GpsCadence {
  const GpsCadence({
    required this.distanceFilterMeters,
    required this.minInterval,
  });

  final int distanceFilterMeters;
  final Duration minInterval;
}

/// A battery-conscious V1 GPS cadence (mandate §9): available-but-idle
/// drivers are tracked coarsely (50m movement, 60s floor); a driver on an
/// active Delivery or Ride is tracked more tightly (15m movement, 20s
/// floor). Never a fixed animation-frame loop.
class GpsPublishPolicy {
  static const idle = GpsCadence(
    distanceFilterMeters: 50,
    minInterval: Duration(seconds: 60),
  );
  static const active = GpsCadence(
    distanceFilterMeters: 15,
    minInterval: Duration(seconds: 20),
  );

  /// `null` means: don't track at all (driver offline, no active work).
  static GpsCadence? cadenceFor(DriverTrackingContext context) {
    if (!context.isTracked) return null;
    return context.hasActiveWork ? active : idle;
  }

  static bool shouldPublish({
    required GpsCadence cadence,
    required DateTime? lastPublishedAt,
    required DateTime now,
  }) {
    if (lastPublishedAt == null) return true;
    return now.difference(lastPublishedAt) >= cadence.minInterval;
  }
}
