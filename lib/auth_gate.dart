import 'package:flutter/material.dart';

import 'screens/welcome_screen.dart';
import 'shell/app_shell.dart';

/// Entry to the app. Shows welcome screen first, then main app.
class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool _showWelcome = true;

  @override
  Widget build(BuildContext context) {
    if (_showWelcome) {
      return WelcomeScreen(
        onGetStarted: () => setState(() => _showWelcome = false),
      );
    }
    return const AppShell();
  }
}