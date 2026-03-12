import 'package:flutter/material.dart';

import '../services/voice_verification_service.dart';
import '../theme/app_theme.dart';

/// Screen for voice verification (NeMo / speaker verification).
/// User records a short utterance; backend verifies identity.
class VoiceVerificationScreen extends StatefulWidget {
  const VoiceVerificationScreen({
    super.key,
    this.onVerified,
    this.onSkip,
    this.showSkipButton = false,
  });

  final VoidCallback? onVerified;
  final VoidCallback? onSkip;
  final bool showSkipButton;

  @override
  State<VoiceVerificationScreen> createState() => _VoiceVerificationScreenState();
}

class _VoiceVerificationScreenState extends State<VoiceVerificationScreen> {
  bool _loading = false;
  String? _message;
  bool _success = false;

  Future<void> _startVerification() async {
    setState(() {
      _loading = true;
      _message = null;
      _success = false;
    });

    final result = await VoiceVerificationService.instance.recordAndVerify(
      durationSeconds: 4,
    );

    if (!mounted) return;
    setState(() {
      _loading = false;
      _message = result.message ?? (result.verified ? 'Stimme verifiziert.' : 'Verifizierung fehlgeschlagen.');
      _success = result.verified;
    });

    if (result.verified && widget.onVerified != null) {
      widget.onVerified!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenAll,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.space32),
              const Text(
                'Stimmverifizierung',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: AppSpacing.space8),
              Text(
                'Sprechen Sie nach dem Start etwa 4 Sekunden. Ihre Stimme wird mit dem NeMo-Modell verifiziert.',
                style: TextStyle(
                  fontSize: 15,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: AppSpacing.space40),
              if (_loading)
                const Center(
                  child: Column(
                    children: [
                      CircularProgressIndicator(color: AppColors.teal),
                      SizedBox(height: AppSpacing.space16),
                      Text(
                        'Aufnahme läuft… Sprechen Sie jetzt.',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                )
              else
                FilledButton(
                  onPressed: _startVerification,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.teal,
                    foregroundColor: AppColors.onAccentDark,
                    padding: AppSpacing.buttonPaddingV,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppRadius.all,
                    ),
                  ),
                  child: const Text('Mit Stimme verifizieren'),
                ),
              if (_message != null) ...[
                const SizedBox(height: AppSpacing.space24),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.space16),
                  decoration: BoxDecoration(
                    color: (_success ? AppColors.success : AppColors.error)
                        .withValues(alpha: 0.15),
                    borderRadius: AppRadius.all,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _success ? Icons.check_circle : Icons.error,
                        color: _success ? AppColors.success : AppColors.error,
                        size: 24,
                      ),
                      const SizedBox(width: AppSpacing.space12),
                      Expanded(
                        child: Text(
                          _message!,
                          style: TextStyle(
                            color: _success ? AppColors.success : AppColors.error,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const Spacer(),
              if (widget.showSkipButton && widget.onSkip != null)
                TextButton(
                  onPressed: _loading ? null : widget.onSkip,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.textSecondary,
                  ),
                  child: const Text('Später'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
