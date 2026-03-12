import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/home_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.onNavigateToChat, this.onNavigateToWorkflows});

  final VoidCallback? onNavigateToChat;
  final VoidCallback? onNavigateToWorkflows;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: HomeColors.background,
        gradient: RadialGradient(
          center: Alignment(0, -0.8),
          radius: 1.4,
          colors: [
            HomeColors.radialGradientTop,
            Color(0x080F2A4A),
            Colors.transparent,
          ],
          stops: [0.0, 0.4, 1.0],
        ),
      ),
      child: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                HomeSpacing.screenPadding,
                HomeSpacing.headerTop,
                HomeSpacing.screenPadding,
                HomeSpacing.navHeight + HomeSpacing.navBottom + 24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Header(),
                  const SizedBox(height: 24),
                  SofiaHero(
                    onTalkToSofia: () {
                      if (widget.onNavigateToChat != null) {
                        widget.onNavigateToChat!();
                      } else {
                        // ignore: use_build_context_synchronously
                        _goChat(context);
                      }
                    },
                  ),
                  const SizedBox(height: 26),
                  SuggestionPills(onOpenWorkflows: widget.onNavigateToWorkflows),
                  const SizedBox(height: HomeSpacing.sectionSpacing),
                  WorkflowSection(onCreateWorkflow: widget.onNavigateToWorkflows),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _goChat(BuildContext context) {
    context.go('/chat');
  }
}

/// 1. Greeting header — calm and powerful.
class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Good morning, Sascha',
          style: TextStyle(
            fontSize: 14,
            color: HomeColors.textSecondary,
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Your AI Command Center',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.3,
            color: HomeColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

/// 2. Hero S.O.F.I.A. — glass card, animated orb, primary CTA.
class SofiaHero extends StatefulWidget {
  const SofiaHero({super.key, required this.onTalkToSofia});

  final VoidCallback onTalkToSofia;

  @override
  State<SofiaHero> createState() => _SofiaHeroState();
}

class _SofiaHeroState extends State<SofiaHero>
    with SingleTickerProviderStateMixin {
  late AnimationController _breathingController;
  late Animation<double> _breathingScale;

  @override
  void initState() {
    super.initState();
    _breathingController = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat(reverse: true);

    _breathingScale = Tween<double>(begin: 1.0, end: 1.06).animate(
      CurvedAnimation(parent: _breathingController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _breathingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(HomeSpacing.radiusCard),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            HomeColors.glassWhite,
            const Color(0x04FFFFFF),
            HomeColors.tealGlow.withOpacity(0.06),
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: HomeColors.tealGlow.withOpacity(0.12),
            blurRadius: 32,
            spreadRadius: -4,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(HomeSpacing.radiusCard),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _breathingScale,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _breathingScale.value,
                    child: child,
                  );
                },
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        HomeColors.tealBright,
                        HomeColors.tealMid,
                        HomeColors.tealDark,
                      ],
                      stops: [0.0, 0.5, 1.0],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: HomeColors.tealBright.withOpacity(0.4),
                        blurRadius: 28,
                        spreadRadius: 2,
                      ),
                      BoxShadow(
                        color: HomeColors.tealMid.withOpacity(0.2),
                        blurRadius: 20,
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'S.O.F.I.A. is ready',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: HomeColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Proactive. Adaptive. In your workflow.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: HomeColors.textSecondary,
                ),
              ),
              const SizedBox(height: 22),
              _PrimaryButton(
                label: 'Talk to Sofia',
                onPressed: widget.onTalkToSofia,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Primary CTA — gradient, glow, press scale.
class _PrimaryButton extends StatefulWidget {
  const _PrimaryButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  State<_PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<_PrimaryButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onPressed,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        child: Container(
          height: 52,
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(HomeSpacing.radiusButton),
            gradient: const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [HomeColors.tealGlow, HomeColors.tealBright],
            ),
            boxShadow: [
              BoxShadow(
                color: HomeColors.tealBright.withOpacity(0.35),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(
            widget.label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: HomeColors.buttonText,
            ),
          ),
        ),
      ),
    );
  }
}

/// 3. Smart suggestions — horizontal glass pills; tap opens Workflows.
class SuggestionPills extends StatefulWidget {
  const SuggestionPills({super.key, this.onOpenWorkflows});

  final VoidCallback? onOpenWorkflows;

  @override
  State<SuggestionPills> createState() => _SuggestionPillsState();
}

class _SuggestionPillsState extends State<SuggestionPills>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  static const List<String> _pills = [
    "Review today's leads",
    'Create automation',
    'Daily briefing',
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..forward();
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SizedBox(
        height: 36,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: _pills.length,
          separatorBuilder: (_, __) => const SizedBox(width: 12),
          itemBuilder: (context, index) {
            return Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: widget.onOpenWorkflows ?? () => context.go('/dashboard'),
                borderRadius: BorderRadius.circular(HomeSpacing.radiusPill),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(HomeSpacing.radiusPill),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      decoration: BoxDecoration(
                        color: HomeColors.glassCard,
                        borderRadius:
                            BorderRadius.circular(HomeSpacing.radiusPill),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _pills[index],
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: HomeColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// 4. Active workflows — title + empty state or cards.
class WorkflowSection extends StatelessWidget {
  const WorkflowSection({super.key, this.onCreateWorkflow});

  final VoidCallback? onCreateWorkflow;

  @override
  Widget build(BuildContext context) {
    const hasWorkflows = false; // placeholder

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Active Automations',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: HomeColors.textPrimary,
          ),
        ),
        const SizedBox(height: 14),
        if (!hasWorkflows) _WorkflowEmptyState(onCreateWorkflow: onCreateWorkflow) else const _WorkflowCards(),
      ],
    );
  }
}

class _WorkflowEmptyState extends StatelessWidget {
  const _WorkflowEmptyState({this.onCreateWorkflow});

  final VoidCallback? onCreateWorkflow;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: HomeColors.glassCard,
        borderRadius: BorderRadius.circular(HomeSpacing.radiusPill),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Your system is ready.',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: HomeColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Deploy your first automation to begin.',
            style: TextStyle(
              fontSize: 14,
              color: HomeColors.textSecondary,
            ),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: onCreateWorkflow ?? () => context.go('/dashboard'),
            style: TextButton.styleFrom(
              foregroundColor: HomeColors.tealBright,
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text('Create workflow →'),
          ),
        ],
      ),
    );
  }
}

class _WorkflowCards extends StatelessWidget {
  const _WorkflowCards();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _WorkflowCard(name: 'Lead follow-up', lastRun: '2h ago'),
          const SizedBox(width: 14),
          _WorkflowCard(name: 'Daily digest', lastRun: '5h ago'),
        ],
      ),
    );
  }
}

class _WorkflowCard extends StatelessWidget {
  const _WorkflowCard({required this.name, required this.lastRun});

  final String name;
  final String lastRun;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0x0AFFFFFF),
        borderRadius: BorderRadius.circular(HomeSpacing.radiusPill),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: HomeColors.tealBright,
                  boxShadow: [
                    BoxShadow(
                      color: HomeColors.tealBright.withOpacity(0.5),
                      blurRadius: 6,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: HomeColors.textPrimary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            lastRun,
            style: TextStyle(
              fontSize: 13,
              color: HomeColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
