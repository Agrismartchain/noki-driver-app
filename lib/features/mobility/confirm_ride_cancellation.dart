import 'package:flutter/material.dart';

import '../../core/i18n/generated/app_localizations.dart';

/// Cancelling an accepted ride is irreversible and is not the same thing as
/// refusing an offer, so it is never a single tap.
Future<bool> confirmRideCancellation(BuildContext context) async {
  final l10n = AppLocalizations.of(context);
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.rideCancelConfirmTitle),
      content: Text(l10n.rideCancelConfirmBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.rideCancelKeepCta),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(l10n.rideActionCancel),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
