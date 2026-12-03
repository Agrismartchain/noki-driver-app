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
    // DRIVER-AUTH-01 (Phase 30, Closure Batch 02): driver phone proof-of-possession - see
    // phone_verification_models.dart's doc comment for why these codes are an assumed contract.
    case 'PHONE_VERIFICATION_CODE_INVALID':
      return l10n.phoneVerificationCodeInvalid;
    case 'PHONE_VERIFICATION_CHALLENGE_EXPIRED':
    case 'PHONE_VERIFICATION_CHALLENGE_INVALID':
      return l10n.phoneVerificationCodeExpired;
    case 'PHONE_ALREADY_VERIFIED_ELSEWHERE':
      return l10n.phoneVerificationAlreadyOwned;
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
