import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors/app_failure.dart';
import '../../core/errors/failure_localizer.dart';
import '../../core/i18n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/ui/noki_ui.dart';
import '../auth/country_calling_code.dart';
import 'phone_verification_controller.dart';
import 'phone_verification_state.dart';

/// DRIVER-AUTH-01 (Phase 30, Closure Batch 02): reached only from Settings
/// ("Verify phone number"), never from the login/MFA redirect chain in
/// `app_router.dart` - a driver who backs out of this screen keeps signing
/// in with e-mail exactly as before, same pattern as `VehiclesScreen`/
/// `DeliveryHistoryScreen` being pushed as an ordinary `MaterialPageRoute`.
class PhoneVerificationScreen extends ConsumerStatefulWidget {
  const PhoneVerificationScreen({super.key});

  @override
  ConsumerState<PhoneVerificationScreen> createState() => _PhoneVerificationScreenState();
}

class _PhoneVerificationScreenState extends ConsumerState<PhoneVerificationScreen> {
  final _phoneFormKey = GlobalKey<FormState>();
  final _codeFormKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _codeController = TextEditingController();
  CountryCallingCode _country = CountryCallingCode.congo;

  @override
  void dispose() {
    _phoneController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  void _submitPhone() {
    if (!(_phoneFormKey.currentState?.validate() ?? false)) return;
    ref.read(phoneVerificationControllerProvider.notifier).requestCode(
          countryCallingCode: _country.callingCode,
          phoneNumber: _phoneController.text.trim(),
        );
  }

  void _resend() {
    ref.read(phoneVerificationControllerProvider.notifier).resendCode(
          countryCallingCode: _country.callingCode,
          phoneNumber: _phoneController.text.trim(),
        );
  }

  void _submitCode() {
    if (!(_codeFormKey.currentState?.validate() ?? false)) return;
    ref.read(phoneVerificationControllerProvider.notifier).confirmCode(
          countryCallingCode: _country.callingCode,
          phoneNumber: _phoneController.text.trim(),
          code: _codeController.text.trim(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final verificationState = ref.watch(phoneVerificationControllerProvider);
    final colors = context.nokiColors;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.phoneVerificationHeadline)),
      body: NokiScreenBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.page,
              AppSpacing.lg,
              AppSpacing.page,
              AppSpacing.xxl,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: NokiSurfaceCard(
                  tone: NokiSurfaceTone.defaultTone,
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: switch (verificationState.step) {
                    PhoneVerificationStep.enterPhone => _PhoneStep(
                        formKey: _phoneFormKey,
                        phoneController: _phoneController,
                        country: _country,
                        onCountryChanged: (value) => setState(() => _country = value),
                        isSubmitting: verificationState.isSubmitting,
                        failure: verificationState.failure,
                        onSubmit: _submitPhone,
                      ),
                    PhoneVerificationStep.enterCode => _CodeStep(
                        formKey: _codeFormKey,
                        codeController: _codeController,
                        isSubmitting: verificationState.isSubmitting,
                        failure: verificationState.failure,
                        onSubmit: _submitCode,
                        onResend: _resend,
                        onEditPhone: () {
                          ref.read(phoneVerificationControllerProvider.notifier).editPhoneNumber();
                        },
                      ),
                    PhoneVerificationStep.verified => _VerifiedStep(
                        phoneMasked: verificationState.verifiedPhoneMasked ?? '',
                        colors: colors,
                      ),
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PhoneStep extends StatelessWidget {
  const _PhoneStep({
    required this.formKey,
    required this.phoneController,
    required this.country,
    required this.onCountryChanged,
    required this.isSubmitting,
    required this.failure,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController phoneController;
  final CountryCallingCode country;
  final ValueChanged<CountryCallingCode> onCountryChanged;
  final bool isSubmitting;
  final AppFailure? failure;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nokiColors;

    return Form(
      key: formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.phoneVerificationEnterPhoneSubheadline,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.textSecondary),
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownButtonHideUnderline(
                child: DropdownButton<CountryCallingCode>(
                  value: country,
                  onChanged: isSubmitting
                      ? null
                      : (value) {
                          if (value != null) onCountryChanged(value);
                        },
                  items: CountryCallingCode.all
                      .map(
                        (c) => DropdownMenuItem(
                          value: c,
                          child: Text('${c.flagEmoji} ${c.callingCode}'),
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: TextFormField(
                  key: const ValueKey('phoneVerificationPhoneField'),
                  controller: phoneController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.telephoneNumber],
                  enabled: !isSubmitting,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(labelText: l10n.loginPhoneLabel),
                  onFieldSubmitted: (_) => onSubmit(),
                  validator: (value) {
                    final digits = value?.trim() ?? '';
                    if (digits.isEmpty) return l10n.loginPhoneRequired;
                    if (!country.isValidNationalNumber(digits)) {
                      return l10n.loginPhoneInvalid;
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),
          if (failure != null) ...[
            const SizedBox(height: AppSpacing.lg),
            Text(
              localizeFailure(context, failure!),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.danger),
            ),
          ],
          const SizedBox(height: AppSpacing.xl),
          ElevatedButton(
            onPressed: isSubmitting ? null : onSubmit,
            child: isSubmitting
                ? SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: colors.actionPrimaryInk),
                  )
                : Text(l10n.phoneVerificationSendCode),
          ),
        ],
      ),
    );
  }
}

class _CodeStep extends StatelessWidget {
  const _CodeStep({
    required this.formKey,
    required this.codeController,
    required this.isSubmitting,
    required this.failure,
    required this.onSubmit,
    required this.onResend,
    required this.onEditPhone,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController codeController;
  final bool isSubmitting;
  final AppFailure? failure;
  final VoidCallback onSubmit;
  final VoidCallback onResend;
  final VoidCallback onEditPhone;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nokiColors;

    return Form(
      key: formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.phoneVerificationCodeSentMessage,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.textSecondary),
          ),
          const SizedBox(height: AppSpacing.xl),
          TextFormField(
            key: const ValueKey('phoneVerificationCodeField'),
            controller: codeController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.oneTimeCode],
            enabled: !isSubmitting,
            maxLength: 6,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: colors.textPrimary,
                  letterSpacing: 3,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
            onFieldSubmitted: (_) => onSubmit(),
            decoration: InputDecoration(
              labelText: l10n.phoneVerificationCodeLabel,
              counterText: '',
            ),
            validator: (value) {
              final v = value?.trim() ?? '';
              if (v.isEmpty) return l10n.phoneVerificationCodeRequired;
              if (!RegExp(r'^\d{6}$').hasMatch(v)) {
                return l10n.phoneVerificationCodeRequired;
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: isSubmitting ? null : onEditPhone,
                child: Text(l10n.phoneVerificationChangeNumber),
              ),
              TextButton(
                onPressed: isSubmitting ? null : onResend,
                child: Text(l10n.phoneVerificationResend),
              ),
            ],
          ),
          if (failure != null) ...[
            const SizedBox(height: AppSpacing.lg),
            Text(
              localizeFailure(context, failure!),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.danger),
            ),
          ],
          const SizedBox(height: AppSpacing.xl),
          ElevatedButton(
            onPressed: isSubmitting ? null : onSubmit,
            child: isSubmitting
                ? SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: colors.actionPrimaryInk),
                  )
                : Text(l10n.phoneVerificationVerify),
          ),
        ],
      ),
    );
  }
}

class _VerifiedStep extends StatelessWidget {
  const _VerifiedStep({required this.phoneMasked, required this.colors});

  final String phoneMasked;
  final NokiColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.check_circle, color: colors.success, size: 40),
        const SizedBox(height: AppSpacing.lg),
        Text(
          l10n.phoneVerificationSuccessMessage,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          phoneMasked,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: AppSpacing.xl),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.phoneVerificationDone),
        ),
      ],
    );
  }
}
