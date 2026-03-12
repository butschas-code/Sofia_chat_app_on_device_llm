import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../supabase_config.dart';
import 'voice_verification_storage.dart';

/// User identity (Supabase or demo). Use [email] / [id] in UI.
class AppUser {
  const AppUser({required this.id, required this.email});
  final String id;
  final String email;
}

const String _demoPrefKey = 'demo_user_email';
const String _demoEmail = 'demo@heybotti.com';
const String _demoPassword = 'demo';

/// Auth state and actions. On web without Supabase key, [isDemoMode] is true and you can log in with demo@heybotti.com / demo.
class AuthService extends ChangeNotifier {
  AuthService() {
    Supabase.instance.client.auth.onAuthStateChange.listen((_) {
      notifyListeners();
    });
    if (kIsWeb) _loadDemoUser();
  }

  AppUser? _demoUser;

  Future<void> _loadDemoUser() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString(_demoPrefKey);
    if (email != null && email.isNotEmpty) {
      _demoUser = AppUser(id: 'demo', email: email);
      notifyListeners();
    }
  }

  bool get isDemoMode =>
      kIsWeb &&
      (supabaseAnonKey.isEmpty ||
          supabaseAnonKey == 'REPLACE_WITH_YOUR_SUPABASE_ANON_KEY');

  AppUser? get currentUser {
    if (_demoUser != null) return _demoUser;
    final u = Supabase.instance.client.auth.currentUser;
    if (u == null) return null;
    return AppUser(id: u.id, email: u.email ?? '');
  }

  /// Returns the current session's access token (JWT) for gRPC to S.O.F.I.A., or null if not signed in.
  Future<String?> getIdToken({bool forceRefresh = false}) async {
    if (_demoUser != null) return null;
    final session = Supabase.instance.client.auth.currentSession;
    if (session == null) return null;
    if (forceRefresh) {
      final updated = await Supabase.instance.client.auth.refreshSession();
      return updated.session?.accessToken;
    }
    return session.accessToken;
  }

  Future<void> signIn(String email, String password) async {
    if (isDemoMode &&
        email.trim().toLowerCase() == _demoEmail &&
        password == _demoPassword) {
      _demoUser = AppUser(id: 'demo', email: _demoEmail);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_demoPrefKey, _demoEmail);
      notifyListeners();
      return;
    }
    await Supabase.instance.client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<void> register(String email, String password) async {
    if (isDemoMode) {
      throw AuthException(
        'Im Demo-Modus keine Registrierung. Nutze Login mit $_demoEmail / $_demoPassword',
      );
    }
    await Supabase.instance.client.auth.signUp(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    _demoUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_demoPrefKey);
    await VoiceVerificationStorage.clear();
    await Supabase.instance.client.auth.signOut();
    notifyListeners();
  }
}