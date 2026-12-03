import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_providers.dart';
import '../../core/api/driver_api_client.dart';
import '../../core/errors/app_failure.dart';
import '../../core/logging/app_logger.dart';
import 'phone_verification_state.dart';

final phoneVerificationControllerProvider =
    NotifierProvider.autoDispose<PhoneVerificationController, PhoneVerificationState>(
  PhoneVerificationController.new,
);

/// DRIVER-AUTH-01 (Phase 30, Closure Batch 02): drives the authenticated
/// driver's own phone-verification flow (Settings -> "Verify phone
/// number"). Deliberately separate from [AuthController]/[AuthState]: this
/// is a post-login, optional, idempotent-to-retry action on the driver's
/// own account, never a login-blocking gate - a driver who never completes
/// it keeps signing in with e-mail exactly as before.
///
/// `autoDispose` so a half-finished attempt (wrong country, stale
/// challenge) does not leak across repeated visits to the screen.
class PhoneVerificationController extends AutoDisposeNotifier<PhoneVerificationState> {
  DriverApiClient get _apiClient => ref.read(driverApiClientProvider);

  @override
  PhoneVerificationState build() => const PhoneVerificationState();

  Future<void> requestCode({
    required String countryCallingCode,
    required String phoneNumber,
  }) async {
    state = state.copyWith(isSubmitting: true, clearFailure: true);
    try {
      final challenge = await _apiClient.requestPhoneVerification(
        countryCallingCode: countryCallingCode,
        phoneNumber: phoneNumber,
      );
      state = state.copyWith(
        step: PhoneVerificationStep.enterCode,
        isSubmitting: false,
        challengeId: challenge.challengeId,
        resendAvailableAt: DateTime.tryParse(challenge.resendAvailableAt),
      );
    } on AppFailure catch (failure) {
      state = state.copyWith(isSubmitting: false, failure: failure);
    } catch (error) {
      AppLogger.warning(
        'Phone verification request failed unexpectedly',
        data: {'errorType': error.runtimeType.toString()},
      );
      state = state.copyWith(
        isSubmitting: false,
        failure: const AppFailure(AppFailureType.unknown),
      );
    }
  }

  /// Same request, re-sent against the existing phone - the backend treats
  /// this exactly like [requestCode] (a fresh challenge supersedes any
  /// live one, mirroring `AuthService`'s single-live-token pattern
  /// elsewhere in this codebase); kept as a distinct method only so the UI
  /// can label it "Resend" without re-collecting the phone number.
  Future<void> resendCode({
    required String countryCallingCode,
    required String phoneNumber,
  }) => requestCode(countryCallingCode: countryCallingCode, phoneNumber: phoneNumber);

  Future<void> confirmCode({
    required String countryCallingCode,
    required String phoneNumber,
    required String code,
  }) async {
    final challengeId = state.challengeId;
    if (challengeId == null || state.step != PhoneVerificationStep.enterCode) {
      return;
    }
    state = state.copyWith(isSubmitting: true, clearFailure: true);
    try {
      final result = await _apiClient.confirmPhoneVerification(
        challengeId: challengeId,
        countryCallingCode: countryCallingCode,
        phoneNumber: phoneNumber,
        code: code,
      );
      state = state.copyWith(
        step: PhoneVerificationStep.verified,
        isSubmitting: false,
        verifiedPhoneMasked: result.phoneMasked,
      );
    } on AppFailure catch (failure) {
      // A dead challenge (expired/invalid) cannot be retried in place -
      // back to entering the phone number, mirroring
      // `AuthController._handleMfaChallengeFailure`'s own distinction
      // between "wrong code, stay put" and "challenge dead, start over".
      if (failure.code == 'DRIVER_PHONE_OTP_EXPIRED' ||
          failure.code == 'DRIVER_PHONE_OTP_CHALLENGE_NOT_FOUND' ||
          failure.code == 'DRIVER_PHONE_OTP_ALREADY_USED') {
        state = state.copyWith(
          step: PhoneVerificationStep.enterPhone,
          isSubmitting: false,
          failure: failure,
          challengeId: null,
        );
        return;
      }
      state = state.copyWith(isSubmitting: false, failure: failure);
    } catch (error) {
      AppLogger.warning(
        'Phone verification confirm failed unexpectedly',
        data: {'errorType': error.runtimeType.toString()},
      );
      state = state.copyWith(
        isSubmitting: false,
        failure: const AppFailure(AppFailureType.unknown),
      );
    }
  }

  /// Lets the driver correct a mistyped number before any code was ever
  /// confirmed - never available once [PhoneVerificationStep.verified].
  void editPhoneNumber() {
    if (state.step == PhoneVerificationStep.verified) return;
    state = state.copyWith(step: PhoneVerificationStep.enterPhone, clearFailure: true);
  }
}
