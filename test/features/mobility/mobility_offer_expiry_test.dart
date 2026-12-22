import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:noki_driver_app/core/api/api_providers.dart';
import 'package:noki_driver_app/core/api/generated/driver_models.generated.dart';
import 'package:noki_driver_app/features/driver_context/driver_context_repository.dart';
import 'package:noki_driver_app/features/mobility/mobility_offer_detail_screen.dart';

import '../../fixtures/fake_driver_api_client.dart';
import '../../fixtures/sample_responses.dart';
import '../../fixtures/test_harness.dart';

const _scope = DriverScope(organizationId: 'org-1', countryCode: 'MA');

void main() {
  testWidgets('an expired offer can no longer be accepted or refused', (tester) async {
    await pumpWithProviders(
      tester,
      MobilityOfferDetailScreen(
        offer: DriverMobilityOfferDto.fromJson(
          sampleMobilityCargoOffer()..['expiresAt'] = '2000-01-01T00:00:00.000Z',
        ),
        scope: _scope,
      ),
      overrides: [driverApiClientProvider.overrideWithValue(FakeDriverApiClient())],
    );

    await tester.scrollUntilVisible(find.byType(ElevatedButton), 200);
    expect(tester.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed, isNull);
    expect(tester.widget<OutlinedButton>(find.byType(OutlinedButton)).onPressed, isNull);
  });
}
