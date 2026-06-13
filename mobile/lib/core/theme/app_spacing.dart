import 'package:flutter/widgets.dart';

/// Spacing y radios MindMarket.
class AppSpacing {
  AppSpacing._();

  // Spacing
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;
  static const double s40 = 40;
  static const double s48 = 48;
  static const double s60 = 60;
  static const double s80 = 80;
  static const double s120 = 120;

  // Border radius
  static const double radiusSmall = 10;
  static const double radiusMd = 20;
  static const double radiusLg = 32;
  static const double radiusCard = 50;
  static const double radiusButton = 50;
  static const double radiusNav = 50;
  static const double radiusIllustration = 64;
  static const double radiusFull = 999;

  static const EdgeInsets pagePadding = EdgeInsets.symmetric(horizontal: s20, vertical: s24);
  static const EdgeInsets cardPadding = EdgeInsets.all(s20);
  static const EdgeInsets buttonPadding = EdgeInsets.symmetric(horizontal: s24, vertical: s12);
}

class Gap extends StatelessWidget {
  final double size;
  const Gap(this.size, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: size, height: size);
  }
}
