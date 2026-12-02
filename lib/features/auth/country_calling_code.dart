/// DRIVER-AUTH-01 (Phase 30): calling codes the Driver login screen offers for phone sign-in.
///
/// Deliberately limited to the countries the backend can actually normalize today
/// (`CustomerPhoneNormalizationService` in noki-api supports exactly CG and CI) -- offering a country
/// here that the backend cannot validate would just move the failure from this picker to a confusing
/// server error. CG (Republic of the Congo) is the pilot country and the default selection.
class CountryCallingCode {
  const CountryCallingCode({
    required this.isoCode,
    required this.callingCode,
    required this.nationalDigitLengths,
    required this.flagEmoji,
  });

  final String isoCode;
  final String callingCode;

  /// Accepted national-number lengths (digits only, after the calling code), for live validation.
  final List<int> nationalDigitLengths;
  final String flagEmoji;

  static const congo = CountryCallingCode(
    isoCode: 'CG',
    callingCode: '+242',
    nationalDigitLengths: [9],
    flagEmoji: '🇨🇬',
  );

  static const ivoryCoast = CountryCallingCode(
    isoCode: 'CI',
    callingCode: '+225',
    nationalDigitLengths: [10],
    flagEmoji: '🇨🇮',
  );

  static const all = [congo, ivoryCoast];

  bool isValidNationalNumber(String digitsOnly) =>
      nationalDigitLengths.contains(digitsOnly.length);

  String toE164(String digitsOnly) => '$callingCode$digitsOnly';
}
