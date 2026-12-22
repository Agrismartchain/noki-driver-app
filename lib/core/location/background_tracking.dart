import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Preparation for background location (see docs/BACKGROUND_GPS.md).
///
/// Off unless the build is made with `--dart-define=NOKI_BACKGROUND_GPS=true`.
/// Even then the driver has to opt in from Settings, and tracking only stays
/// alive while a ride or delivery is active. Not validated on a physical
/// device: do not enable it in a store build before that.
const _backgroundFlag = bool.fromEnvironment('NOKI_BACKGROUND_GPS');

/// Android needs foreground-service permissions that only the debug manifest
/// declares today, so a release build never reports support there. iOS needs
/// the `UIBackgroundModes` entry described in the document.
final backgroundTrackingSupportedProvider = Provider<bool>((ref) {
  if (!_backgroundFlag || kIsWeb) return false;
  return switch (defaultTargetPlatform) {
    TargetPlatform.android => kDebugMode,
    TargetPlatform.iOS => true,
    _ => false,
  };
});

/// Text of the persistent Android notification shown while tracking runs in
/// the background. A non-null notice is what allows background tracking.
@immutable
class BackgroundNotice {
  const BackgroundNotice({required this.title, required this.text});

  final String title;
  final String text;

  @override
  bool operator ==(Object other) =>
      other is BackgroundNotice && other.title == title && other.text == text;

  @override
  int get hashCode => Object.hash(title, text);
}

const _consentPrefsKey = 'noki.settings.background_gps_consent';

/// The driver's explicit opt-in. Defaults to refused and is cleared on logout.
class BackgroundTrackingConsentController extends Notifier<bool> {
  /// Set once the driver (or logout) decides, so a slow restore cannot undo it.
  bool _touched = false;

  @override
  bool build() {
    _restore();
    return false;
  }

  Future<void> _restore() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_consentPrefsKey) == true && !_touched) state = true;
    } catch (_) {
      // Unreadable preferences mean "not granted".
    }
  }

  Future<void> setGranted(bool granted) async {
    _touched = true;
    state = granted;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_consentPrefsKey, granted);
  }
}

final backgroundTrackingConsentProvider =
    NotifierProvider<BackgroundTrackingConsentController, bool>(
      BackgroundTrackingConsentController.new,
    );
