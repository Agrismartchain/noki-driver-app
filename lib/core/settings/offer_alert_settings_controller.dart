import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Whether a new ride offer vibrates the device, in addition to the system
/// alert sound (gamification mission, 2026-12-01: "notification sonore et une
/// vibration configurable"). Same persistence pattern as [ThemeModeController].
const _vibrationEnabledPrefsKey = 'noki.settings.offer_vibration_enabled';

class OfferVibrationSettingController extends Notifier<bool> {
  late final Future<void> ready;

  @override
  bool build() {
    ready = _restore();
    return true;
  }

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getBool(_vibrationEnabledPrefsKey);
    if (stored != null && stored != state) state = stored;
  }

  Future<void> setEnabled(bool enabled) async {
    state = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_vibrationEnabledPrefsKey, enabled);
  }
}

final offerVibrationEnabledProvider =
    NotifierProvider<OfferVibrationSettingController, bool>(
      OfferVibrationSettingController.new,
    );
