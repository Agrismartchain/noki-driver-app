import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/connectivity/connectivity_status.dart';
import '../../core/errors/failure_localizer.dart';
import '../../core/i18n/generated/app_localizations.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/ui/noki_ui.dart';
import 'auth_providers.dart';
import 'auth_state.dart';
import 'country_calling_code.dart';

/// DRIVER-AUTH-01 (Phase 30): phone is the primary sign-in identifier for drivers; e-mail stays
/// available so pre-existing drivers (who have not yet verified a phone number) can keep signing in.
enum _LoginIdentifierMode { phone, email }

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  _LoginIdentifierMode _mode = _LoginIdentifierMode.phone;
  CountryCallingCode _country = CountryCallingCode.congo;

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final identifier = _mode == _LoginIdentifierMode.phone
        ? _country.toE164(_phoneController.text.trim())
        : _emailController.text.trim();
    ref
        .read(authControllerProvider.notifier)
        .login(email: identifier, password: _passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    ref.listen(networkStatusProvider, (previous, next) {
      if (previous?.valueOrNull == NetworkStatus.offline &&
          next.valueOrNull == NetworkStatus.online) {
        ref.read(authControllerProvider.notifier).retrySessionRestore();
      }
    });
    final authState = ref.watch(authControllerProvider);
    final isSubmitting = authState.status == AuthStatus.authenticating;
    final colors = context.nokiColors;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: NokiScreenBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.page,
                AppSpacing.lg,
                AppSpacing.page,
                AppSpacing.xxl,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: (constraints.maxHeight - AppSpacing.xxxl).clamp(
                    0,
                    double.infinity,
                  ),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: NokiSurfaceCard(
                      tone: NokiSurfaceTone.defaultTone,
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      child: Form(
                        key: _formKey,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.md,
                                  ),
                                  child: Image.asset(
                                    'assets/brand/noki_logo.png',
                                    width: 44,
                                    height: 44,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: Semantics(
                                    header: true,
                                    child: Text(
                                      l10n.appTitle,
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall
                                          ?.copyWith(color: colors.textPrimary),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              l10n.loginHeadline,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(color: colors.textPrimary),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              l10n.loginSubheadline,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: colors.textSecondary),
                            ),
                            const SizedBox(height: AppSpacing.xl),
                            if (_mode == _LoginIdentifierMode.phone)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  DropdownButtonHideUnderline(
                                    child: DropdownButton<CountryCallingCode>(
                                      value: _country,
                                      onChanged: isSubmitting
                                          ? null
                                          : (value) {
                                              if (value != null) {
                                                setState(() => _country = value);
                                              }
                                            },
                                      items: CountryCallingCode.all
                                          .map(
                                            (country) => DropdownMenuItem(
                                              value: country,
                                              child: Text(
                                                '${country.flagEmoji} ${country.callingCode}',
                                              ),
                                            ),
                                          )
                                          .toList(),
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _phoneController,
                                      keyboardType: TextInputType.number,
                                      textInputAction: TextInputAction.next,
                                      autofillHints: const [AutofillHints.telephoneNumber],
                                      enabled: !isSubmitting,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                      ],
                                      decoration: InputDecoration(
                                        labelText: l10n.loginPhoneLabel,
                                      ),
                                      validator: (value) {
                                        final digits = value?.trim() ?? '';
                                        if (digits.isEmpty) {
                                          return l10n.loginPhoneRequired;
                                        }
                                        if (!_country.isValidNationalNumber(digits)) {
                                          return l10n.loginPhoneInvalid;
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                ],
                              )
                            else
                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                autofillHints: const [AutofillHints.username],
                                enabled: !isSubmitting,
                                decoration: InputDecoration(
                                  labelText: l10n.loginEmailLabel,
                                ),
                                validator: (value) {
                                  final v = value?.trim() ?? '';
                                  if (v.isEmpty) return l10n.loginEmailRequired;
                                  if (!v.contains('@') || !v.contains('.')) {
                                    return l10n.loginEmailInvalid;
                                  }
                                  return null;
                                },
                              ),
                            const SizedBox(height: AppSpacing.xs),
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: TextButton(
                                onPressed: isSubmitting
                                    ? null
                                    : () => setState(() {
                                        _mode = _mode == _LoginIdentifierMode.phone
                                            ? _LoginIdentifierMode.email
                                            : _LoginIdentifierMode.phone;
                                      }),
                                child: Text(
                                  _mode == _LoginIdentifierMode.phone
                                      ? l10n.loginUseEmailInstead
                                      : l10n.loginUsePhoneInstead,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.done,
                              autofillHints: const [AutofillHints.password],
                              enabled: !isSubmitting,
                              onFieldSubmitted: (_) => _submit(),
                              decoration: InputDecoration(
                                labelText: l10n.loginPasswordLabel,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                  tooltip: _obscurePassword
                                      ? l10n.loginShowPassword
                                      : l10n.loginHidePassword,
                                  onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  ),
                                ),
                              ),
                              validator: (value) =>
                                  (value == null || value.isEmpty)
                                  ? l10n.loginPasswordRequired
                                  : null,
                            ),
                            if (authState.failure != null) ...[
                              const SizedBox(height: AppSpacing.lg),
                              Text(
                                localizeFailure(context, authState.failure!),
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: colors.danger),
                              ),
                            ],
                            if (authState.canRestoreSession) ...[
                              const SizedBox(height: AppSpacing.sm),
                              OutlinedButton.icon(
                                onPressed: isSubmitting
                                    ? null
                                    : () => ref
                                          .read(authControllerProvider.notifier)
                                          .retrySessionRestore(),
                                icon: const Icon(Icons.refresh),
                                label: Text(l10n.loginRestoreSession),
                              ),
                            ],
                            const SizedBox(height: AppSpacing.xl),
                            ElevatedButton(
                              onPressed: isSubmitting ? null : _submit,
                              child: isSubmitting
                                  ? SizedBox(
                                      height: 18,
                                      width: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: colors.actionPrimaryInk,
                                      ),
                                    )
                                  : Text(l10n.loginSubmit),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
