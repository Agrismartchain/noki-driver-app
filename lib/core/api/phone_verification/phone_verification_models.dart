/// Hand-written models for the Driver-side phone proof-of-possession
/// surface, Phase 30 (DRIVER-AUTH-01) Closure Batch 02, AUTH-01 completion.
///
/// Reconciled against the real `noki-api` endpoint (`noki-api` commit
/// `a8cdc30`, `DriverController.requestPhoneOtp`/`verifyPhoneOtp`,
/// `DriverPhoneOtpService`) after it landed. This file was originally
/// written against an assumed contract before that commit existed; the
/// real endpoints differ in path and in the verify response shape (no
/// `phoneE164` field - only a masked phone and a verification timestamp,
/// since the plaintext E.164 isn't returned here).
///
/// REAL ENDPOINTS:
///   - `POST /v1/driver/phone/otp/request` -> [PhoneVerificationChallengeResponseDto]
///   - `POST /v1/driver/phone/otp/verify` -> [PhoneVerificationResultResponseDto]
///
/// TODO(contract-sync): once `noki-shared-contracts` publishes this
/// operation, fold it into `contract/lock.json` -> `includedOperationIds`
/// and delete this hand-written file in favor of the generated equivalent
/// (same TODO pattern as `mfa/mfa_models.dart`).
library;

/// `POST /v1/driver/phone/otp/request` request body.
class PhoneVerificationRequestDto {
  const PhoneVerificationRequestDto({
    required this.countryCallingCode,
    required this.phoneNumber,
  });

  final String countryCallingCode;
  final String phoneNumber;

  Map<String, dynamic> toJson() => {
    'countryCallingCode': countryCallingCode,
    'phoneNumber': phoneNumber,
  };
}

/// `POST /v1/driver/phone/otp/request` -> 200 body. Mirrors
/// `DriverPhoneOtpRequestResponseDto` field-for-field.
class PhoneVerificationChallengeResponseDto {
  const PhoneVerificationChallengeResponseDto({
    required this.challengeId,
    required this.status,
    required this.expiresAt,
    required this.resendAvailableAt,
  });

  final String challengeId;

  /// Always `'PENDING'` on a fresh challenge.
  final String status;
  final String expiresAt;
  final String resendAvailableAt;

  factory PhoneVerificationChallengeResponseDto.fromJson(Map<String, dynamic> json) {
    return PhoneVerificationChallengeResponseDto(
      challengeId: json['challengeId'] as String,
      status: json['status'] as String,
      expiresAt: json['expiresAt'] as String,
      resendAvailableAt: json['resendAvailableAt'] as String,
    );
  }
}

/// `POST /v1/driver/phone/otp/verify` request body.
class PhoneVerificationConfirmDto {
  const PhoneVerificationConfirmDto({
    required this.challengeId,
    required this.countryCallingCode,
    required this.phoneNumber,
    required this.code,
  });

  final String challengeId;
  final String countryCallingCode;
  final String phoneNumber;
  final String code;

  Map<String, dynamic> toJson() => {
    'challengeId': challengeId,
    'countryCallingCode': countryCallingCode,
    'phoneNumber': phoneNumber,
    'code': code,
  };
}

/// `POST /v1/driver/phone/otp/verify` -> 200 body on success: the driver's
/// own `ActorPhoneIdentity` now exists and is verified, enabling
/// phone-number sign-in going forward (see `AuthService.login`, AUTH-01).
/// Mirrors `DriverPhoneOtpVerifyResponseDto` field-for-field - note there is
/// no plaintext `phoneE164` here, only a masked phone and the verification
/// timestamp.
///
/// A failed verification never reaches this type - it throws an
/// [AppFailure] instead, distinguished by its real `DriverPhoneOtpService`
/// `code`: `DRIVER_PHONE_OTP_INVALID`, `DRIVER_PHONE_OTP_EXPIRED` /
/// `DRIVER_PHONE_OTP_CHALLENGE_NOT_FOUND` / `DRIVER_PHONE_OTP_ALREADY_USED`,
/// `DRIVER_PHONE_ALREADY_OWNED` (the number is already owned by a different
/// Actor - never a generic "invalid code" message for this case, to avoid
/// training the driver to retry something that can never succeed), and
/// `DRIVER_PHONE_CHANGE_NOT_SUPPORTED`. `DRIVER_PHONE_OTP_TOO_MANY_ATTEMPTS`
/// and `DRIVER_PHONE_OTP_RESEND_COOLDOWN` are both real 429s and surface
/// through the generic rate-limited failure path instead.
class PhoneVerificationResultResponseDto {
  const PhoneVerificationResultResponseDto({
    required this.verified,
    required this.phoneMasked,
    required this.verifiedAt,
  });

  final bool verified;
  final String phoneMasked;
  final String verifiedAt;

  factory PhoneVerificationResultResponseDto.fromJson(Map<String, dynamic> json) {
    return PhoneVerificationResultResponseDto(
      verified: json['verified'] as bool,
      phoneMasked: json['phoneMasked'] as String,
      verifiedAt: json['verifiedAt'] as String,
    );
  }
}
