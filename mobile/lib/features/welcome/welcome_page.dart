import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';

/// Pantalla de bienvenida (Welcome).
///
/// Hero Display Block de MindMarket: cream canvas + headline grande Inter
/// + ilustración paper-cut + CTAs ghost pill.
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.creamPaper,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(flex: 1),

              // Hero illustration (paper-cut character placeholder)
              Center(
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    color: AppColors.pureWhite,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusIllustration),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Personaje paper-cut estilizado (círculos + rectángulos)
                      Positioned(
                        top: 50,
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: const BoxDecoration(
                            color: AppColors.freshGrass,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 30,
                        child: Container(
                          width: 120,
                          height: 90,
                          decoration: BoxDecoration(
                            color: AppColors.coralPop,
                            borderRadius: BorderRadius.circular(45),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 30,
                        right: 30,
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: const BoxDecoration(
                            color: AppColors.skyPop,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 80,
                        left: 30,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: const BoxDecoration(
                            color: AppColors.sunshinePop,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(flex: 1),

              // Headline display
              Text(
                'Aprende\nsin límites.',
                style: AppTypography.display(color: AppColors.inkBlack),
                textAlign: TextAlign.left,
              ),

              const Gap(20),

              Text(
                'Una plataforma para los que nunca dejan de crecer. Empieza con inglés y explora todo lo que puedas aprender.',
                style: AppTypography.bodyLg(color: AppColors.inkBlack),
                textAlign: TextAlign.left,
              ),

              const Spacer(flex: 2),

              // CTA: Crear cuenta
              _PrimaryCTA(
                label: 'Crear cuenta',
                onPressed: () => context.push('/register'),
              ),

              const Gap(12),

              // CTA: Iniciar sesión (ghost)
              _GhostCTA(
                label: 'Ya tengo cuenta',
                onPressed: () => context.push('/login'),
              ),

              const Gap(24),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrimaryCTA extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _PrimaryCTA({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.inkBlack,
          foregroundColor: AppColors.pureWhite,
          side: BorderSide.none,
          padding: const EdgeInsets.symmetric(vertical: 18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: AppTypography.button(color: AppColors.pureWhite)),
            const Gap(8),
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: AppColors.freshGrass,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GhostCTA extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _GhostCTA({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: AppColors.pureWhite,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          ),
        ),
        child: Text(label, style: AppTypography.button(color: AppColors.inkBlack)),
      ),
    );
  }
}
