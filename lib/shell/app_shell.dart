import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/chat_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/home_screen.dart';
import '../screens/profile_screen.dart';
import '../theme/app_theme.dart';
import '../theme/home_theme.dart';

class AppShell extends StatelessWidget {
  final GoRouterState? state;

  const AppShell({super.key, this.state});

  @override
  Widget build(BuildContext context) {
    if (state != null) {
      return _AppShellContent(
        path: state!.uri.path,
        useRouter: true,
      );
    }
    return const _AppShellWithLocalState();
  }
}

class _AppShellWithLocalState extends StatefulWidget {
  const _AppShellWithLocalState();

  @override
  State<_AppShellWithLocalState> createState() => _AppShellWithLocalStateState();
}

class _AppShellWithLocalStateState extends State<_AppShellWithLocalState> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return _AppShellContent(
      path: _index == 0 ? '/home' : _index == 1 ? '/chat' : _index == 2 ? '/dashboard' : '/profile',
      useRouter: false,
      onTap: (index) => setState(() => _index = index),
    );
  }
}

int _indexFromLocation(String location) {
  if (location.startsWith('/chat')) return 1;
  if (location.startsWith('/dashboard')) return 2;
  if (location.startsWith('/profile')) return 3;
  return 0;
}

class _AppShellContent extends StatelessWidget {
  final String path;
  final bool useRouter;
  final void Function(int)? onTap;

  const _AppShellContent({
    required this.path,
    required this.useRouter,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final currentIndex = _indexFromLocation(path);
    return Scaffold(
      backgroundColor: HomeColors.background,
      body: _AnimatedShellBody(
        path: path,
        buildBody: (String path) => _buildBody(context, path),
      ),
      extendBody: true,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(
          HomeSpacing.navHorizontal,
          0,
          HomeSpacing.navHorizontal,
          HomeSpacing.navBottom,
        ),
        child: _FloatingNav(
          currentIndex: currentIndex,
          useRouter: useRouter,
          onTap: onTap,
        ),
      ),
    );
  }

  static Widget _buildBody(BuildContext context, String path) {
    if (path.startsWith('/chat')) return const ChatScreen();
    if (path.startsWith('/dashboard')) return const DashboardScreen();
    if (path.startsWith('/profile')) return const ProfileScreen();
    if (path.startsWith('/home')) {
      final content = context.widget is _AppShellContent
          ? context.widget as _AppShellContent
          : context.findAncestorWidgetOfExactType<_AppShellContent>();
      final onTap = content?.onTap;
      return HomeScreen(
        onNavigateToChat: onTap == null ? null : () => onTap(1),
        onNavigateToWorkflows: onTap == null ? null : () => onTap(2),
      );
    }
    return const HomeScreen();
  }
}

/// Floating dock nav — glass background, Sofia center with glow.
class _FloatingNav extends StatelessWidget {
  const _FloatingNav({
    required this.currentIndex,
    required this.useRouter,
    required this.onTap,
  });

  final int currentIndex;
  final bool useRouter;
  final void Function(int)? onTap;

  void _navigate(BuildContext context, int index) {
    if (useRouter) {
      switch (index) {
        case 0:
          context.go('/home');
          break;
        case 1:
          context.go('/chat');
          break;
        case 2:
          context.go('/dashboard');
          break;
        case 3:
          context.go('/profile');
          break;
      }
    } else {
      onTap?.call(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(HomeSpacing.radiusNav),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: Container(
            height: HomeSpacing.navHeight,
            decoration: BoxDecoration(
              color: HomeColors.floatingNavBg,
              borderRadius: BorderRadius.circular(HomeSpacing.radiusNav),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.35),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _NavItem(
                  icon: Icons.home_rounded,
                  label: 'Home',
                  selected: currentIndex == 0,
                  onTap: () => _navigate(context, 0),
                ),
                _NavItem(
                  icon: Icons.chat_bubble_rounded,
                  label: 'S.O.F.I.A.',
                  selected: currentIndex == 1,
                  onTap: () => _navigate(context, 1),
                  center: true,
                ),
                _NavItem(
                  icon: Icons.account_tree_rounded,
                  label: 'Workflows',
                  selected: currentIndex == 2,
                  onTap: () => _navigate(context, 2),
                ),
                _NavItem(
                  icon: Icons.person_rounded,
                  label: 'Profile',
                  selected: currentIndex == 3,
                  onTap: () => _navigate(context, 3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.center = false,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final color = selected ? HomeColors.tealBright : HomeColors.navInactive;
    final size = center ? 28.0 : 24.0; // ~10% larger for Sofia

    Widget iconWidget = Icon(icon, color: color, size: size);

    if (center && selected) {
      iconWidget = Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: HomeColors.tealBright.withOpacity(0.35),
              blurRadius: 16,
              spreadRadius: 0,
            ),
          ],
        ),
        child: iconWidget,
      );
    }

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(HomeSpacing.radiusNav),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              iconWidget,
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  color: color,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedShellBody extends StatefulWidget {
  const _AnimatedShellBody({
    required this.path,
    required this.buildBody,
  });

  final String path;
  final Widget Function(String path) buildBody;

  @override
  State<_AnimatedShellBody> createState() => _AnimatedShellBodyState();
}

class _AnimatedShellBodyState extends State<_AnimatedShellBody> {
  static const _duration = Duration(milliseconds: 240);
  static const _curve = Curves.easeOutCubic;

  int? _previousIndex;
  int _direction = 0;

  @override
  void didUpdateWidget(covariant _AnimatedShellBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.path == widget.path) return;
    final oldIndex = _previousIndex ?? _indexFromLocation(oldWidget.path);
    final newIndex = _indexFromLocation(widget.path);
    final delta = newIndex - oldIndex;
    setState(() {
      _direction = delta.clamp(-1, 1);
      _previousIndex = newIndex;
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        _previousIndex = _indexFromLocation(widget.path);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final isInitial = _previousIndex == null;
    final duration = isInitial ? Duration.zero : _duration;

    return AnimatedSwitcher(
      duration: duration,
      switchInCurve: _curve,
      switchOutCurve: _curve,
      transitionBuilder: (Widget child, Animation<double> animation) {
        final slideOffset = Tween<Offset>(
          begin: Offset(_direction * 0.05, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: _curve));
        final fade = animation;
        return FadeTransition(
          opacity: fade,
          child: SlideTransition(
            position: slideOffset,
            child: child,
          ),
        );
      },
      child: KeyedSubtree(
        key: ValueKey<String>(widget.path),
        child: widget.buildBody(widget.path),
      ),
    );
  }
}