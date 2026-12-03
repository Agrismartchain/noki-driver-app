import '../../core/errors/app_failure.dart';

/// DRIVER-AUTH-01 (Phase 30, Closure Batch 02): step of the driver
/// phone-proof-of-possession flow, reached from Settings, never from the
/// login/MFA gate - a driver who skips this keeps signing in with e-mail.
enum PhoneVerificationStep {
  enterPhone,
  enterCode,
  verified,
}

class PhoneVerificationState {
  const PhoneVerificationState({
    this.step = PhoneVerificationStep.enterPhone,
    this.isSubmitting = false,
    this.failure,
    this.challengeId,
    this.verifiedPhoneMasked,
    this.resendAvailableAt,
  });

  final PhoneVerificationStep step;
  final bool isSubmitting;
  final AppFailure? failure;

  /// Opaque challenge id returned by `requestPhoneVerification`, echoed
  /// back on confirm. Never an access token, never persisted.
  final String? challengeId;

  /// Set only once [step] reaches [PhoneVerificationStep.verified].
  final String? verifiedPhoneMasked;

  /// Server-advised instant (ISO-8601) before which "resend code" is
  /// disabled. Display-only, like `AppFailure.retryAfterSeconds` elsewhere
  /// in this app - the backend is the final authority on throttling.
  final DateTime? resendAvailableAt;

  PhoneVerificationState copyWith({
    PhoneVerificationStep? step,
    bool? isSubmitting,
    AppFailure? failure,
    String? challengeId,
    String? verifiedPhoneMasked,
    DateTime? resendAvailableAt,
    bool clearFailure = false,
  }) {
    return PhoneVerificationState(
      step: step ?? this.step,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      failure: clearFailure ? null : (failure ?? this.failure),
      challengeId: challengeId ?? this.challengeId,
      verifiedPhoneMasked: verifiedPhoneMasked ?? this.verifiedPhoneMasked,
      resendAvailableAt: resendAvailableAt ?? this.resendAvailableAt,
    );
  }
}
