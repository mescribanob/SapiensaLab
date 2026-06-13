import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import 'app_spacing.dart';

/// Tema global de la app SapiensaLab, alineado con la guía MindMarket.
class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.creamPaper,
      colorScheme: const ColorScheme.light(
        primary: AppColors.freshGrass,
        onPrimary: AppColors.inkBlack,
        secondary: AppColors.coralPop,
        onSecondary: AppColors.pureWhite,
        surface: AppColors.pureWhite,
        onSurface: AppColors.inkBlack,
        error: AppColors.coralPop,
        onError: AppColors.pureWhite,
      ),
      textTheme: TextTheme(
        displayLarge: AppTypography.display(),
        displayMedium: AppTypography.headingLg(),
        headlineLarge: AppTypography.heading(),
        headlineMedium: AppTypography.headingSm(),
        titleLarge: AppTypography.subheading(),
        bodyLarge: AppTypography.bodyLg(),
        bodyMedium: AppTypography.body(),
        bodySmall: AppTypography.bodySm(),
        labelLarge: AppTypography.button(),
        labelSmall: AppTypography.micro(),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.creamPaper,
        foregroundColor: AppColors.inkBlack,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.headingSm(),
      ),
      cardTheme: CardThemeData(
        color: AppColors.pureWhite,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.pureWhite,
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        hintStyle: AppTypography.body(color: AppColors.stoneGray),
        labelStyle: AppTypography.bodySm(),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          borderSide: const BorderSide(color: AppColors.inkBlack, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          borderSide: const BorderSide(color: AppColors.inkBlack, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          borderSide: const BorderSide(color: AppColors.freshGrass, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          borderSide: const BorderSide(color: AppColors.coralPop, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.pureWhite,
          foregroundColor: AppColors.inkBlack,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: AppTypography.button(),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
            side: const BorderSide(color: AppColors.inkBlack, width: 1.5),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.inkBlack,
          textStyle: AppTypography.button(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.hairlineMist,
        thickness: 1,
        space: 1,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.pureWhite,
        selectedItemColor: AppColors.inkBlack,
        unselectedItemColor: AppColors.stoneGray,
        selectedLabelStyle: AppTypography.micro(),
        unselectedLabelStyle: AppTypography.micro(),
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
    );
  }
}
