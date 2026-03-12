/// Supabase project URL and anon key for auth and backend.
/// Set SUPABASE_ANON_KEY via --dart-define=SUPABASE_ANON_KEY=your_key
/// or (web only) put it in web/config.json so login works without rebuild.
const String supabaseUrl = String.fromEnvironment(
  'SUPABASE_URL',
  defaultValue: 'https://emubzqneessxuunnwvpj.supabase.co',
);

const String _defaultAnonKey = String.fromEnvironment(
  'SUPABASE_ANON_KEY',
  defaultValue: 'REPLACE_WITH_YOUR_SUPABASE_ANON_KEY',
);

/// Runtime key (set from web/config.json on web). Otherwise same as compile-time default.
String _runtimeAnonKey = _defaultAnonKey;

String get supabaseAnonKey => _runtimeAnonKey;

/// Called from main() when key is loaded from web/config.json.
void setSupabaseAnonKey(String key) {
  if (key.isNotEmpty && key != 'REPLACE_WITH_YOUR_SUPABASE_ANON_KEY') {
    _runtimeAnonKey = key;
  }
}

/// Voice verification (NeMo / speaker verification) endpoint.
/// Backend receives multipart audio and returns { "verified": true/false }.
/// Example: Supabase Edge Function 'voice-verify' or your NeMo service URL.
const String voiceVerificationEndpoint = String.fromEnvironment(
  'VOICE_VERIFICATION_ENDPOINT',
  defaultValue: 'https://emubzqneessxuunnwvpj.supabase.co/functions/v1/voice-verify',
);

// ─── S.O.F.I.A. Voice Service (gRPC) ─────────────────────────────────────────
/// API key for S.O.F.I.A. gRPC (x-api-key header). Set via --dart-define=SOFIA_API_KEY=...
/// or (web) in config.json as SOFIA_API_KEY.
const String _defaultSofiaApiKey = String.fromEnvironment(
  'SOFIA_API_KEY',
  defaultValue: '',
);

String _runtimeSofiaApiKey = _defaultSofiaApiKey;

String get sofiaApiKey => _runtimeSofiaApiKey;

void setSofiaApiKey(String key) {
  if (key.isNotEmpty) _runtimeSofiaApiKey = key;
}
