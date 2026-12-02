import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:noki_driver_app/core/api/api_providers.dart';
import 'package:noki_driver_app/core/api/generated/driver_models.generated.dart';
import 'package:noki_driver_app/core/errors/app_failure.dart';
import 'package:noki_driver_app/core/storage/storage_providers.dart';
import 'package:noki_driver_app/features/auth/login_screen.dart';

import '../../fixtures/fake_driver_api_client.dart';
import '../../fixtures/fake_session_storage.dart';
import '../../fixtures/test_harness.dart';

const _fakeTokens = AuthTokensResponseDto(
  tokenType: 'Bearer',
  accessToken: 'tok-fresh',
  refreshToken: 'ref-fresh',
  accessTokenExpiresIn: 900,
  refreshTokenExpiresIn: 2592000,
);

void main() {
  // DRIVER-AUTH-01 (Phase 30): phone is now the default, primary sign-in identifier for drivers.
  group('phone sign-in (default mode)', () {
    testWidgets('shows phone and password validation errors when submitting an empty form', (tester) async {
      final client = FakeDriverApiClient();
      await pumpWithProviders(
        tester,
        const LoginScreen(),
        overrides: [
          driverApiClientProvider.overrideWithValue(client),
          secureSessionStorageProvider.overrideWithValue(FakeSecureSessionStorage()),
        ],
      );

      await tester.tap(find.text('Sign in'));
      await tester.pumpAndSettle();

      expect(find.text('Enter your phone number'), findsOneWidget);
      expect(find.text('Enter your password'), findsOneWidget);
      expect(client.loginCallCount, 0);
    });

    testWidgets('rejects a national number of the wrong length for the selected country (CG default)', (tester) async {
      await pumpWithProviders(
        tester,
        const LoginScreen(),
        overrides: [
          driverApiClientProvider.overrideWithValue(FakeDriverApiClient()),
          secureSessionStorageProvider.overrideWithValue(FakeSecureSessionStorage()),
        ],
      );

      await tester.enterText(find.byType(TextFormField).first, '123'); // too short for CG (9 digits)
      await tester.enterText(find.byType(TextFormField).last, 'secret123');
      await tester.tap(find.text('Sign in'));
      await tester.pumpAndSettle();

      expect(find.text('Enter a valid phone number for this country'), findsOneWidget);
    });

    testWidgets('normalizes a valid CG national number to E.164 (+242) before sending it', (tester) async {
      final client = FakeDriverApiClient()..loginResponse = _fakeTokens;
      await pumpWithProviders(
        tester,
        const LoginScreen(),
        overrides: [
          driverApiClientProvider.overrideWithValue(client),
          secureSessionStorageProvider.overrideWithValue(FakeSecureSessionStorage()),
        ],
      );

      await tester.enterText(find.byType(TextFormField).first, '060000000'); // 9 digits
      await tester.enterText(find.byType(TextFormField).last, 'secret123');
      await tester.tap(find.text('Sign in'));
      await tester.pumpAndSettle();

      expect(client.lastLoginIdentifier, '+242060000000');
    });

    testWidgets('switches to e-mail mode and back via the toggle link', (tester) async {
      await pumpWithProviders(
        tester,
        const LoginScreen(),
        overrides: [
          driverApiClientProvider.overrideWithValue(FakeDriverApiClient()),
          secureSessionStorageProvider.overrideWithValue(FakeSecureSessionStorage()),
        ],
      );

      expect(find.text('Phone number'), findsOneWidget);
      expect(find.text('Email'), findsNothing);

      await tester.tap(find.text('Use e-mail instead'));
      await tester.pumpAndSettle();

      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Phone number'), findsNothing);
      expect(find.text('Use phone number instead'), findsOneWidget);

      await tester.tap(find.text('Use phone number instead'));
      await tester.pumpAndSettle();

      expect(find.text('Phone number'), findsOneWidget);
    });
  });

  // DRIVER-AUTH-01 (Phase 30): legacy drivers keep signing in with e-mail -- reached via the toggle.
  group('e-mail sign-in (legacy drivers, via toggle)', () {
    Future<void> switchToEmailMode(WidgetTester tester) async {
      await tester.tap(find.text('Use e-mail instead'));
      await tester.pumpAndSettle();
    }

    testWidgets('shows validation errors when submitting an empty form', (tester) async {
      final client = FakeDriverApiClient();
      await pumpWithProviders(
        tester,
        const LoginScreen(),
        overrides: [
          driverApiClientProvider.overrideWithValue(client),
          secureSessionStorageProvider.overrideWithValue(FakeSecureSessionStorage()),
        ],
      );

      await switchToEmailMode(tester);
      await tester.tap(find.text('Sign in'));
      await tester.pumpAndSettle();

      expect(find.text('Enter your email address'), findsOneWidget);
      expect(find.text('Enter your password'), findsOneWidget);
      expect(client.loginCallCount, 0);
    });

    testWidgets('rejects a malformed email address', (tester) async {
      await pumpWithProviders(
        tester,
        const LoginScreen(),
        overrides: [
          driverApiClientProvider.overrideWithValue(FakeDriverApiClient()),
          secureSessionStorageProvider.overrideWithValue(FakeSecureSessionStorage()),
        ],
      );

      await switchToEmailMode(tester);
      await tester.enterText(find.byType(TextFormField).first, 'not-an-email');
      await tester.enterText(find.byType(TextFormField).last, 'secret');
      await tester.tap(find.text('Sign in'));
      await tester.pumpAndSettle();

      expect(find.text('Enter a valid email address'), findsOneWidget);
    });

    testWidgets('sends the typed e-mail unchanged', (tester) async {
      final client = FakeDriverApiClient()..loginResponse = _fakeTokens;
      await pumpWithProviders(
        tester,
        const LoginScreen(),
        overrides: [
          driverApiClientProvider.overrideWithValue(client),
          secureSessionStorageProvider.overrideWithValue(FakeSecureSessionStorage()),
        ],
      );

      await switchToEmailMode(tester);
      await tester.enterText(find.byType(TextFormField).first, 'driver@example.test');
      await tester.enterText(find.byType(TextFormField).last, 'secret123');
      await tester.tap(find.text('Sign in'));
      await tester.pumpAndSettle();

      expect(client.lastLoginIdentifier, 'driver@example.test');
    });

    testWidgets('shows a loading indicator while the login call is in flight', (tester) async {
      final client = FakeDriverApiClient()..loginDelay = const Duration(milliseconds: 200);
      client.loginFailure = const AppFailure(AppFailureType.unauthenticated);

      await pumpWithProviders(
        tester,
        const LoginScreen(),
        overrides: [
          driverApiClientProvider.overrideWithValue(client),
          secureSessionStorageProvider.overrideWithValue(FakeSecureSessionStorage()),
        ],
      );

      await switchToEmailMode(tester);
      await tester.enterText(find.byType(TextFormField).first, 'driver@example.test');
      await tester.enterText(find.byType(TextFormField).last, 'secret123');
      await tester.tap(find.text('Sign in'));
      await tester.pump(); // one frame: authenticating state should be visible

      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.pumpAndSettle();
    });

    testWidgets('shows a clean error message when the backend rejects credentials', (tester) async {
      final client = FakeDriverApiClient()..loginFailure = const AppFailure(AppFailureType.unauthenticated);

      await pumpWithProviders(
        tester,
        const LoginScreen(),
        overrides: [
          driverApiClientProvider.overrideWithValue(client),
          secureSessionStorageProvider.overrideWithValue(FakeSecureSessionStorage()),
        ],
      );

      await switchToEmailMode(tester);
      await tester.enterText(find.byType(TextFormField).first, 'driver@example.test');
      await tester.enterText(find.byType(TextFormField).last, 'wrong-password');
      await tester.tap(find.text('Sign in'));
      await tester.pumpAndSettle();

      expect(find.text('Your session has expired. Sign in again.'), findsOneWidget);
    });
  });

  testWidgets('toggling the password visibility icon reveals the password field', (tester) async {
    await pumpWithProviders(
      tester,
      const LoginScreen(),
      overrides: [
        driverApiClientProvider.overrideWithValue(FakeDriverApiClient()),
        secureSessionStorageProvider.overrideWithValue(FakeSecureSessionStorage()),
      ],
    );

    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
    expect(find.byIcon(Icons.visibility_off_outlined), findsNothing);

    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
    expect(find.byIcon(Icons.visibility_outlined), findsNothing);
  });
}
