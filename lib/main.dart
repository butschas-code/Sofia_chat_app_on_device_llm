import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'services/api_client_platform.dart';
import 'services/auth_service.dart';
import 'auth_gate.dart';
import 'supabase_config.dart';
import 'theme/app_theme.dart';

Future<void> _loadConfig() async {
  if (kIsWeb) {
    try {
      final uri = Uri.base.resolve('config.json');
      final response = await Dio().get<Map<String, dynamic>>(uri.toString());
      _applyConfig(response.data);
    } catch (_) {
      // config.json missing or invalid
    }
    return;
  }
  // Mobile (APK): load config from bundled asset so no web deploy is needed
  try {
    final json = await rootBundle.loadString('assets/config.json');
    final data = jsonDecode(json) as Map<String, dynamic>?;
    _applyConfig(data);
  } catch (_) {
    // Use compile-time defaults from supabase_config / api_client_platform
  }
}

void _applyConfig(Map<String, dynamic>? data) {
  if (data == null) return;
  final key = data['SUPABASE_ANON_KEY'] as String?;
  if (key != null && key.isNotEmpty) setSupabaseAnonKey(key);
  final chatUrl = data['CHAT_BASE_URL'] as String?;
  if (chatUrl != null && chatUrl.isNotEmpty) {
    ApiClientPlatform.setChatBaseUrl(chatUrl);
  }
  final chatKey = data['CHAT_API_KEY'] as String? ?? data['API_KEY'] as String?;
  if (chatKey != null && chatKey.isNotEmpty) {
    ApiClientPlatform.setChatApiKey(chatKey);
  }
  final sofiaKey = data['SOFIA_API_KEY'] as String?;
  if (sofiaKey != null && sofiaKey.isNotEmpty) setSofiaApiKey(sofiaKey);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await _loadConfig();

  await Supabase.initialize(
    url: supabaseUrl,
    anonKey: supabaseAnonKey,
  );

  runApp(const HeybottiApp());
}

class HeybottiApp extends StatelessWidget {
  const HeybottiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthService(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        home: const AuthGate(),
      ),
    );
  }
}