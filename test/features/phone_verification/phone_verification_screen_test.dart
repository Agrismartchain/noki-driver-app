import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:noki_driver_app/core/api/api_providers.dart';
import 'package:noki_driver_app/core/api/phone_verification/phone_verification_models.dart';
import 'package:noki_driver_app/core/errors/app_failure.dart';
import 'package:noki_driver_app/core/i18n/generated/app_localizations.dart';
import 'package:noki_driver_app/core/theme/app_colors.dart';
import 'package:noki_driver_app/core/theme/app_theme.dart';
import 'package:noki_driver_app/features/phone_verification/phone_verification_screen.dart';

import '../../fixtures/fake_driver_api_client.dart';

Future<ProviderContainer> _pump(
  WidgetTester tester,
  FakeDriverApiClient client,
) async {
  final container = ProviderContainer(
    overrides: [driverApiClientProvider.overrideWithValue(client)],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: buildNokiTheme(NokiColors.light, Brightness.light),
        home: const PhoneVerificationScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

void main() {
  testWidgets('entering a valid phone number requests a code and moves to the code step', (tester) async {
    final client = FakeDriverApiClient()
      ..requestPhoneVerificationResponse = PhoneVerificationChallengeResponseDto.fromJson({
        'challengeId': 'challenge-1',
        'status': 'PENDING',
        'expiresAt': '2026-12-03T12:10:00.000Z',
        'resendAvailableAt': '2026-12-03T12:01:00.000Z',
      });

    await _pump(tester, client);

    await tester.enterText(find.byKey(const ValueKey('phoneVerificationPhoneField')), '061234567');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();

    expect(client.requestPhoneVerificationCallCount, 1);
    expect(client.lastRequestPhoneVerificationPhone, '+242061234567');
    expect(find.byKey(const ValueKey('phoneVerificationCodeField')), findsOneWidget);
  });

  testWidgets('an invalid national number is rejected client-side before any API call', (tester) async {
    final client = FakeDriverApiClient();

    await _pump(tester, client);

    await tester.enterText(find.byKey(const ValueKey('phoneVerificationPhoneField')), '123');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();

    expect(client.requestPhoneVerificationCallCount, 0);
  });

  testWidgets('confirming the correct code shows the verified success state', (tester) async {
    final client = FakeDriverApiClient()
      ..requestPhoneVerificationResponse = PhoneVerificationChallengeResponseDto.fromJson({
        'challengeId': 'challenge-1',
        'status': 'PENDING',
        'expiresAt': '2026-12-03T12:10:00.000Z',
        'resendAvailableAt': '2026-12-03T12:01:00.000Z',
      })
      ..confirmPhoneVerificationResponse = const PhoneVerificationResultResponseDto(
        verified: true,
        phoneMasked: '+242*****67',
        verifiedAt: '2026-12-03T12:01:30.000Z',
      );

    await _pump(tester, client);
    await tester.enterText(find.byKey(const ValueKey('phoneVerificationPhoneField')), '061234567');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const ValueKey('phoneVerificationCodeField')), '123456');
    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();

    expect(client.lastConfirmPhoneVerificationChallengeId, 'challenge-1');
    expect(client.lastConfirmPhoneVerificationCode, '123456');
    expect(find.text('Your phone number is verified. You can now sign in with it.'), findsOneWidget);
    expect(find.text('+242*****67'), findsOneWidget);
  });

  testWidgets('a wrong code shows a distinct error and stays on the code step', (tester) async {
    final client = FakeDriverApiClient()
      ..requestPhoneVerificationResponse = PhoneVerificationChallengeResponseDto.fromJson({
        'challengeId': 'challenge-1',
        'status': 'PENDING',
        'expiresAt': '2026-12-03T12:10:00.000Z',
        'resendAvailableAt': '2026-12-03T12:01:00.000Z',
      })
      ..confirmPhoneVerificationFailure = const AppFailure(
        AppFailureType.validation,
        code: 'DRIVER_PHONE_OTP_INVALID',
      );

    await _pump(tester, client);
    await tester.enterText(find.byKey(const ValueKey('phoneVerificationPhoneField')), '061234567');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const ValueKey('phoneVerificationCodeField')), '000000');
    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();

    expect(find.text("That code isn't valid. Try again."), findsOneWidget);
    expect(find.byKey(const ValueKey('phoneVerificationCodeField')), findsOneWidget);
  });

  testWidgets('an expired challenge resets back to the phone step', (tester) async {
    final client = FakeDriverApiClient()
      ..requestPhoneVerificationResponse = PhoneVerificationChallengeResponseDto.fromJson({
        'challengeId': 'challenge-1',
        'status': 'PENDING',
        'expiresAt': '2026-12-03T12:10:00.000Z',
        'resendAvailableAt': '2026-12-03T12:01:00.000Z',
      })
      ..confirmPhoneVerificationFailure = const AppFailure(
        AppFailureType.conflict,
        code: 'DRIVER_PHONE_OTP_EXPIRED',
      );

    await _pump(tester, client);
    await tester.enterText(find.byKey(const ValueKey('phoneVerificationPhoneField')), '061234567');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const ValueKey('phoneVerificationCodeField')), '000000');
    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('phoneVerificationPhoneField')), findsOneWidget);
    expect(find.text('This code expired. Request a new one.'), findsOneWidget);
  });

  testWidgets('a phone already owned by another account shows a non-enumerating distinct message', (tester) async {
    final client = FakeDriverApiClient()
      ..requestPhoneVerificationResponse = PhoneVerificationChallengeResponseDto.fromJson({
        'challengeId': 'challenge-1',
        'status': 'PENDING',
        'expiresAt': '2026-12-03T12:10:00.000Z',
        'resendAvailableAt': '2026-12-03T12:01:00.000Z',
      })
      ..confirmPhoneVerificationFailure = const AppFailure(
        AppFailureType.conflict,
        code: 'DRIVER_PHONE_ALREADY_OWNED',
      );

    await _pump(tester, client);
    await tester.enterText(find.byKey(const ValueKey('phoneVerificationPhoneField')), '061234567');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const ValueKey('phoneVerificationCodeField')), '123456');
    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();

    expect(find.text('This phone number is already linked to another account.'), findsOneWidget);
  });

  testWidgets('resend calls the request endpoint again with the same phone number', (tester) async {
    final client = FakeDriverApiClient()
      ..requestPhoneVerificationResponse = PhoneVerificationChallengeResponseDto.fromJson({
        'challengeId': 'challenge-1',
        'status': 'PENDING',
        'expiresAt': '2026-12-03T12:10:00.000Z',
        'resendAvailableAt': '2026-12-03T12:01:00.000Z',
      });

    await _pump(tester, client);
    await tester.enterText(find.byKey(const ValueKey('phoneVerificationPhoneField')), '061234567');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Resend code'));
    await tester.pumpAndSettle();

    expect(client.requestPhoneVerificationCallCount, 2);
    expect(client.lastRequestPhoneVerificationPhone, '+242061234567');
  });
}
