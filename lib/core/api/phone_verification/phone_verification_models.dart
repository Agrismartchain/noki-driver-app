/// Hand-written models for the Driver-side phone proof-of-possession
/// surface, Phase 30 (DRIVER-AUTH-01) Closure Batch 02, AUTH-01 completion.
///
/// This endpoint pair is being built concurrently by a sibling work stream
/// in `noki-api` (a narrow Driver-scoped OTP send/verify orchestration that
/// reuses the existing OTP provider-dispatch infrastructure without
/// touching Customer OTP behavior or Wirepick/OTP Provider Hub config - see
/// `CustomerAuthRequestOtpDto`/`CustomerAuthRequestOtpResponseDto`/
/// `CustomerAuthVerifyOtpDto` in `noki-api`'s `customer-auth` module, which
/// this shape deliberately mirrors). At the time this file was written, no
/// `noki-api` commit implementing the Driver-side endpoint had landed yet,
/// so the request/response shapes below are an ASSUMED CONTRACT, modeled
/// directly on the Customer OTP DTOs' own field names and semantics, not a
/// confirmed one. Treat this file as provisional:
///
/// ASSUMED ENDPOINTS:
///   - `POST /v1/driver/phone-verification/request` -> [PhoneVerificationChallengeResponseDto]
///   - `POST /v1/driver/phone-verification/confirm` -> [PhoneVerificationResultResponseDto]
///
/// TODO(contract-sync): once the real `noki-api` endpoint lands, diff its
/// actual controller/DTOs against this file and correct any mismatch
/// (field names, status codes, error `code`s) before this ships. Also fold
/// into `contract/lock.json` -> `includedOperationIds` once
/// `noki-shared-contracts` publishes it, then delete this file in favor of
/// the generated equivalent (same TODO pattern as `mfa/mfa_models.dart`).
library;

/// `POST /v1/driver/phone-verification/request` request body.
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

/// `POST /v1/driver/phone-verification/request` -> 200/201 body. Mirrors
/// `CustomerAuthRequestOtpResponseDto` field-for-field.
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

/// `POST /v1/driver/phone-verification/confirm` request body.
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

/// `POST /v1/driver/phone-verification/confirm` -> 200 body on success: the
/// driver's own `ActorPhoneIdentity` now exists and is verified, enabling
/// phone-number sign-in going forward (see `AuthService.login`, AUTH-01).
///
/// A failed confirmation never reaches this type - it throws an
/// [AppFailure] instead, distinguished by its `code` (expected values, by
/// analogy with the Customer OTP flow and this repo's other distinct-code
/// conventions): `PHONE_VERIFICATION_CODE_INVALID`,
/// `PHONE_VERIFICATION_CHALLENGE_EXPIRED` /
/// `PHONE_VERIFICATION_CHALLENGE_INVALID`, and
/// `PHONE_ALREADY_VERIFIED_ELSEWHERE` (the number is already owned by a
/// different Actor - never a generic "invalid code" message for this case,
/// to avoid training the driver to retry something that can never
/// succeed).
class PhoneVerificationResultResponseDto {
  const PhoneVerificationResultResponseDto({
    required this.verified,
    required this.phoneE164,
  });

  final bool verified;
  final String phoneE164;

  factory PhoneVerificationResultResponseDto.fromJson(Map<String, dynamic> json) {
    return PhoneVerificationResultResponseDto(
      verified: json['verified'] as bool,
      phoneE164: json['phoneE164'] as String,
    );
  }
}
