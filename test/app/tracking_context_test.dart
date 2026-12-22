import 'package:flutter_test/flutter_test.dart';
import 'package:noki_driver_app/app/tracking_coordinator.dart';
import 'package:noki_driver_app/core/api/generated/driver_models.generated.dart';
import 'package:noki_driver_app/features/driver_context/driver_context_repository.dart';

import '../fixtures/sample_responses.dart';

const _scope = DriverScope(organizationId: 'org-1', countryCode: 'MA');

DriverAvailabilityResponseDto _availability(String status) =>
    DriverAvailabilityResponseDto.fromJson(
      sampleAvailability(mobilityStatus: status),
    );

void main() {
  test('an offline driver with no work is not tracked', () {
    final context = ambientTrackingContext(
      scope: _scope,
      availability: _availability('OFFLINE'),
      currentRide: null,
      activeMissionId: null,
    );

    expect(context.isTracked, isFalse);
  });

  test('active work is tracked whatever the availability says', () {
    final context = ambientTrackingContext(
      scope: _scope,
      availability: _availability('BUSY'),
      currentRide: MobilityRideDetailDto.fromJson(sampleMobilityRide()),
      activeMissionId: 'shipment-1',
    );

    expect(context.activeRideId, 'ride-1');
    expect(context.activeMissionId, 'shipment-1');
    expect(context.hasActiveWork, isTrue);
  });

  test('a finished ride is not active work', () {
    final context = ambientTrackingContext(
      scope: _scope,
      availability: _availability('AVAILABLE'),
      currentRide: MobilityRideDetailDto.fromJson(
        sampleMobilityRide()..['status'] = 'COMPLETED',
      ),
      activeMissionId: null,
    );

    expect(context.hasActiveWork, isFalse);
    expect(context.mobilityAvailable, isTrue);
  });
}
