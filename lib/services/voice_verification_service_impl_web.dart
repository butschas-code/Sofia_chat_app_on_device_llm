import 'voice_verification_service.dart';

/// Web stub: voice verification not supported in browser.
Future<VoiceVerificationResult> uploadAndVerifyPath(String path) async {
  return const VoiceVerificationResult(
    verified: false,
    message: 'Stimmverifizierung nur in der App (iOS/Android) verfügbar.',
  );
}
