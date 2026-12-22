import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/api/generated/driver_models.generated.dart';
import '../core/i18n/generated/app_localizations.dart';
import '../core/location/background_tracking.dart';
import '../core/location/gps_publish_policy.dart';
import '../core/location/gps_publisher.dart';
import '../core/location/location_repository.dart';
import '../features/availability/availability_repository.dart';
import '../features/delivery/delivery_repository.dart';
import '../features/driver_context/driver_context_repository.dart';
import '../features/mobility/mobility_repository.dart';

/// What the publisher should track, from backend state alone - independent of
/// which tab or screen happens to be open.
///
/// A driver with a Mobility profile who has gone OFFLINE is not tracked while
/// idle. Active work is tracked whatever the availability says.
DriverTrackingContext ambientTrackingContext({
  required DriverScope scope,
  required DriverAvailabilityResponseDto? availability,
  required MobilityRideDetailDto? currentRide,
  required String? activeMissionId,
}) {
  final rideIsActive =
      currentRide != null &&
      currentRide.status != MobilityRideDetailDtoStatus.completed &&
      currentRide.status != MobilityRideDetailDtoStatus.cancelled;
  final mobility = availability?.mobilityAvailabilityStatus;
  final offline =
      mobility ==
      DriverAvailabilityResponseDtoMobilityAvailabilityStatus.offline;
  return DriverTrackingContext(
    scope: scope,
    deliveryAvailable:
        !offline &&
        availability?.deliveryStatus ==
            DriverAvailabilityResponseDtoDeliveryStatus.active,
    mobilityAvailable:
        mobility ==
        DriverAvailabilityResponseDtoMobilityAvailabilityStatus.available,
    activeRideId: rideIsActive ? currentRide.id : null,
    activeMissionId: activeMissionId,
  );
}

/// Keeps [GpsPublisherController] in step with the driver's work for as long
/// as the signed-in shell is mounted, and stops it when the shell goes away
/// (logout, session expiry).
class TrackingCoordinator extends ConsumerStatefulWidget {
  const TrackingCoordinator({
    super.key,
    required this.scope,
    required this.child,
  });

  final DriverScope? scope;
  final Widget child;

  @override
  ConsumerState<TrackingCoordinator> createState() =>
      _TrackingCoordinatorState();
}

class _TrackingCoordinatorState extends ConsumerState<TrackingCoordinator> {
  late final GpsPublisherController _publisher;

  @override
  void initState() {
    super.initState();
    // A freshly built shell is on screen: clear any pause left over from a
    // session that ended while the app was in the background.
    _publisher = ref.read(gpsPublisherControllerProvider)
      ..resumeForForeground();
  }

  @override
  void dispose() {
    _publisher.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scope = widget.scope;
    if (scope == null) return widget.child;

    final availability = ref.watch(availabilityProvider(scope)).valueOrNull;
    final currentRide = ref.watch(currentRideProvider(scope)).valueOrNull;
    final missions = ref
        .watch(missionListByStatusProvider((scope, 'OUT_FOR_DELIVERY')))
        .valueOrNull;
    // Watched so that granting permission restarts a stream that had failed.
    ref.watch(locationPermissionStateProvider);

    final l10n = AppLocalizations.of(context);
    final notice =
        ref.watch(backgroundTrackingSupportedProvider) &&
            ref.watch(backgroundTrackingConsentProvider)
        ? BackgroundNotice(
            title: l10n.backgroundGpsNoticeTitle,
            text: l10n.backgroundGpsNoticeText,
          )
        : null;

    final tracking = ambientTrackingContext(
      scope: scope,
      availability: availability,
      currentRide: currentRide,
      activeMissionId: missions == null || missions.items.isEmpty
          ? null
          : missions.items.first.id,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _publisher
        ..setBackgroundNotice(notice)
        ..updateContext(tracking);
    });

    return widget.child;
  }
}
