import 'dart:ui';

import 'package:flutter/material.dart';

/// Premium home screen design tokens — deep charcoal, teal glow, no hard borders.
class HomeColors {
  HomeColors._();

  static const Color background = Color(0xFF0D1117);
  static const Color radialGradientTop = Color(0xFF0F2A4A);

  static const Color textPrimary = Color(0xEBFFFFFF);   // rgba(255,255,255,0.92)
  static const Color textSecondary = Color(0x99FFFFFF);  // rgba(255,255,255,0.6)
  static const Color textMuted = Color(0x59FFFFFF);      // rgba(255,255,255,0.35)

  static const Color tealGlow = Color(0xFF1C6E8C);
  static const Color tealBright = Color(0xFF68F1C0);
  static const Color tealMid = Color(0xFF3BB8FF);
  static const Color tealDark = Color(0xFF0F2A4A);

  static const Color buttonText = Color(0xFF041318);
  static const Color glassWhite = Color(0x08FFFFFF);
  static const Color glassCard = Color(0x05FFFFFF);
  static const Color floatingNavBg = Color(0xD914181F);  // rgba(20,24,32,0.85)
  static const Color navInactive = Color(0x66FFFFFF);    // rgba(255,255,255,0.4)
}

/// 8pt grid. Screen padding 24, section 28–40, radius 16–22.
class HomeSpacing {
  HomeSpacing._();

  static const double screenPadding = 24;
  static const double sectionSpacing = 34;
  static const double radiusCard = 22;
  static const double radiusButton = 16;
  static const double radiusPill = 18;
  static const double radiusNav = 24;
  static const double headerTop = 18;
  static const double navBottom = 20;
  static const double navHorizontal = 20;
  static const double navHeight = 70;
}
