import 'package:flutter/material.dart';

import '../theme/home_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const List<void> _workflows = [];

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
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: _workflows.isEmpty
              ? const _WorkflowsEmptyState()
              : const _WorkflowsListPlaceholder(),
        ),
      ),
    );
  }
}

class _WorkflowsEmptyState extends StatelessWidget {
  const _WorkflowsEmptyState();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        HomeSpacing.screenPadding,
        HomeSpacing.headerTop,
        HomeSpacing.screenPadding,
        HomeSpacing.navHeight + HomeSpacing.navBottom + 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Workflows',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.3,
              color: HomeColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your automations',
            style: TextStyle(
              fontSize: 14,
              color: HomeColors.textSecondary,
            ),
          ),
          const SizedBox(height: 34),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: HomeColors.glassCard,
              borderRadius: BorderRadius.circular(HomeSpacing.radiusCard),
              boxShadow: [
                BoxShadow(
                  color: HomeColors.tealGlow.withOpacity(0.08),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                Icon(
                  Icons.account_tree_rounded,
                  size: 56,
                  color: HomeColors.textMuted,
                ),
                const SizedBox(height: 24),
                Text(
                  'Your system is ready.',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: HomeColors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Deploy your first automation to begin.',
                  style: TextStyle(
                    fontSize: 15,
                    color: HomeColors.textSecondary,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Container(
                  height: 52,
                  width: double.infinity,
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
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(HomeSpacing.radiusButton),
                      child: const Center(
                        child: Text(
                          'Create first workflow',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: HomeColors.buttonText,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WorkflowsListPlaceholder extends StatelessWidget {
  const _WorkflowsListPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(HomeSpacing.screenPadding),
      child: Center(
        child: Text(
          'Workflows list',
          style: TextStyle(
            color: HomeColors.textSecondary,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
