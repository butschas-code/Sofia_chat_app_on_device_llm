import 'package:shared_preferences/shared_preferences.dart';

const String _keyVoiceVerified = 'voice_verified';

/// Persists whether the current user has passed voice verification (NeMo).
/// Cleared on sign-out so user must re-verify after next login.
class VoiceVerificationStorage {
  VoiceVerificationStorage._();

  static Future<SharedPreferences> get _prefs async =>
      SharedPreferences.getInstance();

  static Future<bool> isVerified() async {
    final prefs = await _prefs;
    return prefs.getBool(_keyVoiceVerified) ?? false;
  }

  static Future<void> setVerified(bool value) async {
    final prefs = await _prefs;
    await prefs.setBool(_keyVoiceVerified, value);
  }

  /// Call on sign-out so next login requires voice verification again.
  static Future<void> clear() async {
    final prefs = await _prefs;
    await prefs.remove(_keyVoiceVerified);
  }
}
