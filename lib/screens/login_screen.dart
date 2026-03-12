import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/auth_service.dart';
import '../supabase_config.dart';
import '../theme/app_theme.dart';

String _authErrorMessage(Object e) {
  if (e is AuthException) return e.message;
  final s = e.toString();
  if (s.contains('Invalid login credentials')) return 'Invalid email or password.';
  if (s.contains('Email not confirmed')) return 'Please confirm your email before signing in.';
  if (s.contains('invalid') && (s.contains('api key') || s.contains('anon') || s.contains('key'))) {
    return 'App not configured: Supabase key missing. Rebuild the APK with '
        '--dart-define=SUPABASE_ANON_KEY=your_key';
  }
  return s;
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool _loading = false;
  String? _error;

  Future<void> _login() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await context.read<AuthService>().signIn(
            _email.text.trim(),
            _password.text.trim(),
          );
    } catch (e) {
      setState(() => _error = _authErrorMessage(e));
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _register() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await context.read<AuthService>().register(
            _email.text.trim(),
            _password.text.trim(),
          );
    } catch (e) {
      setState(() => _error = _authErrorMessage(e));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom +
        MediaQuery.viewInsetsOf(context).bottom;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.space24,
            AppSpacing.space32,
            AppSpacing.space24,
            bottomPadding + AppSpacing.space48,
          ),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.space32),

              // Show config warning when Supabase key is not set (e.g. APK built without --dart-define)
              if (supabaseAnonKey.isEmpty ||
                  supabaseAnonKey == 'REPLACE_WITH_YOUR_SUPABASE_ANON_KEY') ...[
                Container(
                  padding: const EdgeInsets.all(AppSpacing.space12),
                  decoration: BoxDecoration(
                    color: AppColors.error.withOpacity(0.15),
                    borderRadius: AppRadius.all,
                    border: Border.all(color: AppColors.error.withOpacity(0.5)),
                  ),
                  child: const Text(
                    'Login not configured.\n\n'
                    '1) Add SUPABASE_ANON_KEY to web/config.json, deploy to heybotti.web.app, '
                    'then restart this app.\n\n'
                    '2) Or rebuild: flutter build apk --release --dart-define=SUPABASE_ANON_KEY=your_key',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: AppSpacing.space16),
              ],

              // Centered round Heybotti logo
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: Image.asset(
                    'assets/images/heybotti_logo_round.png',
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.space28),

              // Welcome (larger, bold, white)
              const Text(
                'Welcome',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),

              const SizedBox(height: AppSpacing.space8),

              // Subtitle lines (smaller, grey)
              const Text(
                'Decisions just got lighter.',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.space4),
              const Text(
                'Automations that clear the way.',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              if (context.read<AuthService>().isDemoMode) ...[
                const SizedBox(height: AppSpacing.space16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.space16,
                    vertical: AppSpacing.space12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.teal.withValues(alpha: 0.15),
                    borderRadius: AppRadius.all,
                    border: Border.all(
                      color: AppColors.teal.withValues(alpha: 0.5),
                    ),
                  ),
                  child: const Text(
                    'Demo-Login (ohne Supabase):\ndemo@heybotti.com / demo',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.teal,
                      height: 1.35,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.space40),

              // Email in glass container
              _GlassField(
                child: TextField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  spellCheckConfiguration:
                      const SpellCheckConfiguration.disabled(),
                  enableSuggestions: false,
                  autocorrect: false,
                  enabled: !_loading,
                  style: const TextStyle(color: AppColors.text),
                  decoration: InputDecoration(
                    hintText: 'Email',
                    hintStyle: const TextStyle(color: AppColors.textSecondary),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: AppSpacing.inputPadding,
                    isDense: true,
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.space16),

              // Password in glass container
              _GlassField(
                child: TextField(
                  controller: _password,
                  obscureText: true,
                  spellCheckConfiguration:
                      const SpellCheckConfiguration.disabled(),
                  enableSuggestions: false,
                  autocorrect: false,
                  enabled: !_loading,
                  style: const TextStyle(color: AppColors.text),
                  decoration: InputDecoration(
                    hintText: 'Password',
                    hintStyle: const TextStyle(color: AppColors.textSecondary),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: AppSpacing.inputPadding,
                    isDense: true,
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.space24),

              if (_error != null) ...[
                Text(
                  _error!,
                  style: const TextStyle(
                    color: AppColors.error,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.space16),
              ],

              // Teal primary button
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _loading ? null : _login,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.teal,
                    foregroundColor: AppColors.onAccentDark,
                    padding: AppSpacing.buttonPaddingV,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppRadius.all,
                    ),
                  ),
                  child: const Text('Login'),
                ),
              ),

              const SizedBox(height: AppSpacing.space16),

              TextButton(
                onPressed: _loading ? null : _register,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.text,
                ),
                child: const Text('Create account'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Dark gray glass container with subtle BackdropFilter blur (iOS-style).
class _GlassField extends StatelessWidget {
  const _GlassField({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadius.all,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface.withOpacity(0.7),
            borderRadius: AppRadius.all,
            border: Border.all(
              color: AppColors.border.withOpacity(0.6),
              width: 1,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
