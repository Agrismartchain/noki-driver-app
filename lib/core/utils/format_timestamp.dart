import 'package:flutter/material.dart';

/// A backend ISO-8601 timestamp as local date and time in the app's language.
/// An unparsable value is returned unchanged rather than hidden.
String formatTimestamp(BuildContext context, String iso) {
  final parsed = DateTime.tryParse(iso)?.toLocal();
  if (parsed == null) return iso;
  final material = MaterialLocalizations.of(context);
  final time = material.formatTimeOfDay(
    TimeOfDay.fromDateTime(parsed),
    alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
  );
  return '${material.formatShortDate(parsed)} · $time';
}
