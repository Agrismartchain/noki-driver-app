import 'package:flutter/widgets.dart';

import '../i18n/generated/app_localizations.dart';
import 'app_failure.dart';

/// Turns an [AppFailure] into the one user-facing string it should ever
/// produce. Technical detail (status code, raw backend message) stays in
/// logs only - see AppLogger.
String localizeFailure(BuildContext context, AppFailure failure) {
  final l10n = AppLocalizations.of(context);
  // Several distinct MFA failures all share one AppFailureType (every one
  // of them is a 401 `unauthenticated` - see mfa.service.ts) but need
  // different copy, so these are checked by the backend's structured
  // `code` first; anything else falls through to the generic type switch
  // below unchanged.
  switch (failure.code) {
    case 'MFA_CODE_INVALID':
      return l10n.errorMfaCodeInvalid;
    case 'MFA_CHALLENGE_INVALID':
      return l10n.errorMfaChallengeExpired;
    case 'MFA_LOCKED':
      return l10n.errorMfaLocked;
    // BUG-002/DRIVER-AUTH-01 (Phase 30): the API now gives login-credential failure and refresh/session
    // expiry distinct codes (see auth.service.ts `invalidCredentials()`/`invalidRefreshToken()`) so an
    // initial wrong-password 401 no longer renders as "your session has expired". `errorUnauthenticated`
    // remains the fallback for a 401 with no specific code (e.g. a mid-session access-token rejection),
    // where "session expired" is the correct message.
    case 'INVALID_CREDENTIALS':
      return l10n.errorInvalidCredentials;
    case 'SESSION_EXPIRED':
      return l10n.errorSessionExpired;
    // DRIVER-AUTH-01 (Phase 30, Closure Batch 02): driver phone proof-of-possession.
    // Reconciled against the real noki-api contract (POST /v1/driver/phone/otp/{request,verify},
    // commit a8cdc30) after it landed - these are the real DriverPhoneOtpService error codes,
    // no longer an assumed contract.
    case 'DRIVER_PHONE_OTP_INVALID':
      return l10n.phoneVerificationCodeInvalid;
    case 'DRIVER_PHONE_OTP_EXPIRED':
    case 'DRIVER_PHONE_OTP_CHALLENGE_NOT_FOUND':
    case 'DRIVER_PHONE_OTP_ALREADY_USED':
      return l10n.phoneVerificationCodeExpired;
    case 'DRIVER_PHONE_ALREADY_OWNED':
      return l10n.phoneVerificationAlreadyOwned;
    case 'DRIVER_PHONE_CHANGE_NOT_SUPPORTED':
      return l10n.phoneVerificationChangeNotSupported;
    // DRIVER_PHONE_OTP_TOO_MANY_ATTEMPTS and DRIVER_PHONE_OTP_RESEND_COOLDOWN are both real
    // 429s (see driver-phone-otp.service.ts's rateLimited() helper) - no code-specific case
    // needed, they fall through to the generic AppFailureType.rateLimited branch below, same
    // as every other throttled endpoint (AUTH-07).
  }
  switch (failure.type) {
    case AppFailureType.network:
      return l10n.errorNetwork;
    case AppFailureType.timeout:
      return l10n.errorTimeout;
    case AppFailureType.unauthenticated:
      return l10n.errorUnauthenticated;
    case AppFailureType.forbidden:
      return l10n.errorForbidden;
    case AppFailureType.notFound:
      return l10n.errorNotFound;
    case AppFailureType.validation:
      return l10n.errorValidation;
    case AppFailureType.conflict:
      return l10n.errorConflict;
    case AppFailureType.rateLimited:
      // AUTH-07 (Phase 30): show the server's advisory retry countdown when it provided one.
      final retryAfterSeconds = failure.retryAfterSeconds;
      return retryAfterSeconds != null
          ? l10n.errorRateLimitedWithSeconds(retryAfterSeconds)
          : l10n.errorRateLimited;
    case AppFailureType.server:
      return l10n.errorServer;
    case AppFailureType.unknown:
      return l10n.errorUnknown;
  }
}
