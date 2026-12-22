import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:noki_driver_app/core/api/api_providers.dart';
import 'package:noki_driver_app/core/api/generated/driver_models.generated.dart';
import 'package:noki_driver_app/features/driver_context/driver_context_repository.dart';
import 'package:noki_driver_app/features/mobility/mobility_ride_screen.dart';

import '../../fixtures/fake_driver_api_client.dart';
import '../../fixtures/sample_responses.dart';
import '../../fixtures/test_harness.dart';

const _scope = DriverScope(organizationId: 'org-1', countryCode: 'MA');

void main() {
  testWidgets('cancelling an accepted ride requires confirmation', (tester) async {
    final client = FakeDriverApiClient()
      ..mobilityRideByIdResponse = MobilityRideDetailDto.fromJson(sampleMobilityRide());

    await pumpWithProviders(
      tester,
      const MobilityRideScreen(rideId: 'ride-1', scope: _scope),
      overrides: [driverApiClientProvider.overrideWithValue(client)],
    );

    final cancel = find.widgetWithText(OutlinedButton, 'Cancel ride');
    await tester.ensureVisible(cancel);
    await tester.tap(cancel);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keep the ride'));
    await tester.pumpAndSettle();

    expect(client.lastTransitionMobilityRideBody, isNull);
  });

  testWidgets(
    'a DRIVER_ASSIGNED ride only offers "mark en route" and "cancel", never "complete"',
    (tester) async {
      final client = FakeDriverApiClient()
        ..mobilityRideByIdResponse = MobilityRideDetailDto.fromJson(
          sampleMobilityRide(),
        );

      await pumpWithProviders(
        tester,
        const MobilityRideScreen(rideId: 'ride-1', scope: _scope),
        overrides: [driverApiClientProvider.overrideWithValue(client)],
      );

      expect(
        find.widgetWithText(ElevatedButton, 'Mark en route'),
        findsOneWidget,
      );
      expect(
        find.widgetWithText(OutlinedButton, 'Cancel ride'),
        findsOneWidget,
      );
      expect(find.text('Complete ride'), findsNothing);
      expect(find.text('Start ride'), findsNothing);
    },
  );

  testWidgets(
    'an IN_PROGRESS ride offers "complete" and "cancel", never "mark en route" again',
    (tester) async {
      final client = FakeDriverApiClient()
        ..mobilityRideByIdResponse = MobilityRideDetailDto.fromJson(
          sampleMobilityRide(status: 'IN_PROGRESS'),
        );

      await pumpWithProviders(
        tester,
        const MobilityRideScreen(rideId: 'ride-1', scope: _scope),
        overrides: [driverApiClientProvider.overrideWithValue(client)],
      );

      expect(
        find.widgetWithText(ElevatedButton, 'Complete ride'),
        findsOneWidget,
      );
      expect(
        find.widgetWithText(OutlinedButton, 'Cancel ride'),
        findsOneWidget,
      );
      expect(find.text('Mark en route'), findsNothing);
    },
  );

  testWidgets('a COMPLETED ride is terminal - no action buttons at all', (
    tester,
  ) async {
    final client = FakeDriverApiClient()
      ..mobilityRideByIdResponse = MobilityRideDetailDto.fromJson(
        sampleMobilityRide(status: 'COMPLETED'),
      );

    await pumpWithProviders(
      tester,
      const MobilityRideScreen(rideId: 'ride-1', scope: _scope),
      overrides: [driverApiClientProvider.overrideWithValue(client)],
    );

    expect(
      find.text('No actions available for this ride right now'),
      findsOneWidget,
    );
    expect(find.byType(ElevatedButton), findsNothing);
  });

  testWidgets(
    'tapping "mark en route" calls the transition endpoint with DRIVER_EN_ROUTE and refreshes',
    (tester) async {
      final client = FakeDriverApiClient()
        ..mobilityRideByIdResponse = MobilityRideDetailDto.fromJson(
          sampleMobilityRide(),
        )
        ..transitionMobilityRideResponse = MobilityRideDetailDto.fromJson(
          sampleMobilityRide(status: 'DRIVER_EN_ROUTE'),
        );

      await pumpWithProviders(
        tester,
        const MobilityRideScreen(rideId: 'ride-1', scope: _scope),
        overrides: [driverApiClientProvider.overrideWithValue(client)],
      );

      await tester.tap(find.widgetWithText(ElevatedButton, 'Mark en route'));
      await tester.pumpAndSettle();

      expect(
        client.lastTransitionMobilityRideBody?.status,
        TransitionMobilityRideDtoStatus.driverEnRoute,
      );
    },
  );

  testWidgets(
    'an active CARGO ride renders as "Cargo" with its real pickup/dropoff, not Unknown',
    (tester) async {
      final client = FakeDriverApiClient()
        ..mobilityRideByIdResponse = MobilityRideDetailDto.fromJson(
          sampleMobilityRide(serviceType: 'CARGO'),
        );

      await pumpWithProviders(
        tester,
        const MobilityRideScreen(rideId: 'ride-1', scope: _scope),
        overrides: [driverApiClientProvider.overrideWithValue(client)],
      );

      expect(find.text('Cargo'), findsOneWidget);
      expect(find.text('Unknown'), findsNothing);
      expect(find.text('Gare Casa-Voyageurs'), findsOneWidget);
      expect(find.text('Aéroport Mohammed V'), findsOneWidget);
    },
  );

  testWidgets(
    'an active CARGO ride renders the real Cargo load summary (vehicle class + weight), never fabricated',
    (tester) async {
      final client = FakeDriverApiClient()
        ..mobilityRideByIdResponse = MobilityRideDetailDto.fromJson(
          sampleMobilityRide(
            serviceType: 'CARGO',
            cargoSummary: sampleDriverCargoSummary(),
          ),
        );

      await pumpWithProviders(
        tester,
        const MobilityRideScreen(rideId: 'ride-1', scope: _scope),
        overrides: [driverApiClientProvider.overrideWithValue(client)],
      );

      expect(find.text('Van'), findsOneWidget);
      expect(find.text('400 kg'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('Palettes de ciment'), findsOneWidget);
    },
  );

  testWidgets('an active TAXI ride shows no Cargo section at all', (
    tester,
  ) async {
    final client = FakeDriverApiClient()
      ..mobilityRideByIdResponse = MobilityRideDetailDto.fromJson(
        sampleMobilityRide(),
      );

    await pumpWithProviders(
      tester,
      const MobilityRideScreen(rideId: 'ride-1', scope: _scope),
      overrides: [driverApiClientProvider.overrideWithValue(client)],
    );

    expect(find.text('Cargo'), findsNothing);
  });
}
