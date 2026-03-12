/// Shared config for the API client (used by both IO and web).
/// On web, [setChatBaseUrl] can be called from main() after loading config.json.
class ApiClientPlatform {
  ApiClientPlatform._();

  static const String _defaultBaseUrl = 'https://api.heybotti.com';
  static String? _runtimeBaseUrl;
  static String? _chatApiKey;

  static String get baseUrl => _runtimeBaseUrl ?? _defaultBaseUrl;
  static String? get chatApiKey => _chatApiKey;

  /// Set from web/config.json (CHAT_BASE_URL) so Chat zu eurem LLM-Server geht.
  static void setChatBaseUrl(String? url) {
    if (url != null && url.isNotEmpty) {
      _runtimeBaseUrl = url.endsWith('/') ? url.substring(0, url.length - 1) : url;
    } else {
      _runtimeBaseUrl = null;
    }
  }

  /// Set from config (CHAT_API_KEY or API_KEY). Sent as x-api-key header for chat.
  static void setChatApiKey(String? key) {
    _chatApiKey = key?.trim().isEmpty == true ? null : key?.trim();
  }
}
