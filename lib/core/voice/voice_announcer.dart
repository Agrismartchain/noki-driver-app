import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../i18n/locale_controller.dart';

/// Whether voice announcements (new-offer readout, amount readout) are
/// enabled, in addition to the sound/vibration alert (gamification mission,
/// 2026-12-01: "instructions vocales simples", "lecture du montant
/// proposé"). Same persistence pattern as [OfferVibrationSettingController].
const _voiceEnabledPrefsKey = 'noki.settings.voice_announcements_enabled';

class VoiceAnnouncementSettingController extends Notifier<bool> {
  late final Future<void> ready;

  @override
  bool build() {
    ready = _restore();
    return true;
  }

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getBool(_voiceEnabledPrefsKey);
    if (stored != null && stored != state) state = stored;
  }

  Future<void> setEnabled(bool enabled) async {
    state = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_voiceEnabledPrefsKey, enabled);
  }
}

final voiceAnnouncementsEnabledProvider =
    NotifierProvider<VoiceAnnouncementSettingController, bool>(
      VoiceAnnouncementSettingController.new,
    );

String _ttsLocaleFor(Locale? locale) {
  switch (locale?.languageCode) {
    case 'en':
      return 'en-US';
    case 'ar':
      return 'ar';
    case 'fr':
    default:
      return 'fr-FR';
  }
}

/// Thin wrapper over `flutter_tts` -- strictly on-device synthesis, no text
/// or audio is ever sent to an external provider. One shared instance so a
/// new announcement interrupts a stale one instead of queuing behind it
/// (a driver must always hear the CURRENT offer, never a stale one).
class VoiceAnnouncer {
  VoiceAnnouncer(this._ref);

  final Ref _ref;
  final FlutterTts _tts = FlutterTts();

  Future<void> speak(String text) async {
    if (!_ref.read(voiceAnnouncementsEnabledProvider)) return;
    final locale = _ref.read(localeProvider);
    try {
      await _tts.setSpeechRate(0.48);
      await _tts.setLanguage(_ttsLocaleFor(locale));
      await _tts.stop();
      await _tts.speak(text);
    } on MissingPluginException {
      debugPrint('NOKI: voice engine unavailable');
    } on PlatformException {
      debugPrint('NOKI: voice announcement failed');
    }
  }

  Future<void> stop() async {
    try {
      await _tts.stop();
    } on MissingPluginException {
      debugPrint('NOKI: voice engine unavailable');
    } on PlatformException {
      debugPrint('NOKI: voice engine stop failed');
    }
  }
}

final voiceAnnouncerProvider = Provider<VoiceAnnouncer>((ref) {
  final announcer = VoiceAnnouncer(ref);
  ref.onDispose(() {
    announcer.stop();
  });
  return announcer;
});
