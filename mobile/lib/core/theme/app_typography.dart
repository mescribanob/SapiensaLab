import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Escala tipográfica MindMarket: Inter en un solo sistema, de 9 a 144px.
class AppTypography {
  AppTypography._();

  static TextStyle _base({required double size, required FontWeight weight, required double height, double? letterSpacing}) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
      color: AppColors.inkBlack,
    );
  }

  // Display (hero) — 140-144px
  static TextStyle display({Color? color}) =>
      _base(size: 96, weight: FontWeight.w500, height: 0.95, letterSpacing: -5.76)
          .copyWith(color: color);

  static TextStyle displayLg({Color? color}) =>
      _base(size: 120, weight: FontWeight.w500, height: 0.95, letterSpacing: -7.2)
          .copyWith(color: color);

  // Headings
  static TextStyle headingLg({Color? color}) =>
      _base(size: 64, weight: FontWeight.w500, height: 1.2, letterSpacing: -3.84)
          .copyWith(color: color);

  static TextStyle heading({Color? color}) =>
      _base(size: 42, weight: FontWeight.w500, height: 1.15, letterSpacing: -1.68)
          .copyWith(color: color);

  static TextStyle headingSm({Color? color}) =>
      _base(size: 30, weight: FontWeight.w500, height: 1.2).copyWith(color: color);

  // Body
  static TextStyle subheading({Color? color}) =>
      _base(size: 20, weight: FontWeight.w400, height: 1.25).copyWith(color: color);

  static TextStyle bodyLg({Color? color}) =>
      _base(size: 18, weight: FontWeight.w400, height: 1.5).copyWith(color: color);

  static TextStyle body({Color? color}) =>
      _base(size: 17, weight: FontWeight.w400, height: 1.5).copyWith(color: color);

  static TextStyle bodySm({Color? color}) =>
      _base(size: 15, weight: FontWeight.w400, height: 1.5).copyWith(color: color);

  // UI
  static TextStyle button({Color? color}) =>
      _base(size: 15, weight: FontWeight.w500, height: 1.2).copyWith(color: color);

  static TextStyle caption({Color? color}) =>
      _base(size: 13, weight: FontWeight.w400, height: 1.4, letterSpacing: 0.1)
          .copyWith(color: color ?? AppColors.stoneGray);

  static TextStyle micro({Color? color}) =>
      _base(size: 11, weight: FontWeight.w500, height: 1.3, letterSpacing: 0.4)
          .copyWith(color: color ?? AppColors.stoneGray);
}
