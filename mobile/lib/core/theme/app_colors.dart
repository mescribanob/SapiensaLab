import 'package:flutter/material.dart';

/// Paleta de colores MindMarket aplicada a SapiensaLab.
///
/// El canvas principal es cream paper (cálido, no blanco nuclear).
/// El verde fresh-grass es el único acento estructural (nav, borders, toggles).
class AppColors {
  AppColors._();

  // ── Marca y acentos ──
  static const Color freshGrass = Color(0xFF8ED462);
  static const Color coralPop = Color(0xFFFF705D);
  static const Color skyPop = Color(0xFF2BA0FF);
  static const Color sunshinePop = Color(0xFFF5E211);

  // ── Textos ──
  static const Color inkBlack = Color(0xFF2C2E2A);
  static const Color pureInk = Color(0xFF000000);
  static const Color stoneGray = Color(0xFF80827F);

  // ── Superficies ──
  static const Color creamPaper = Color(0xFFF5F1E4);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color sandstone = Color(0xFFE0DBCE);
  static const Color hairlineMist = Color(0xFFD5D5D4);
}
