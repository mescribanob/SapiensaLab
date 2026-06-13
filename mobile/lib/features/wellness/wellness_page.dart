import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../home/home_providers.dart';

class WellnessPage extends ConsumerWidget {
  const WellnessPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final daily = ref.watch(dailyMotivationProvider);
    return Scaffold(
      backgroundColor: AppColors.creamPaper,
      appBar: AppBar(
        title: Text('Bienestar', style: AppTypography.headingSm()),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            // Mensaje del día (big card)
            daily.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('No se pudo cargar el mensaje', style: AppTypography.body()),
              data: (msg) => Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: AppColors.pureWhite,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('MENSAJE DEL DÍA', style: AppTypography.micro()),
                    const Gap(12),
                    Text(msg, style: AppTypography.heading()),
                  ],
                ),
              ),
            ),

            const Gap(20),

            // Footer accent band (yellow)
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: AppColors.sunshinePop,
                borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('COMUNIDAD', style: AppTypography.micro()),
                  const Gap(12),
                  Text('Pronto podrás compartir tus logros con otros aprendices.',
                      style: AppTypography.headingSm()),
                ],
              ),
            ),

            const Gap(20),
            _TipCard(
              icon: Icons.bedtime,
              title: 'Descansa bien',
              body: 'Dormir bien ayuda a tu cerebro a consolidar lo aprendido.',
            ),
            const Gap(12),
            _TipCard(
              icon: Icons.directions_walk,
              title: 'Muévete',
              body: 'Una caminata de 10 minutos recarga tu atención.',
            ),
            const Gap(12),
            _TipCard(
              icon: Icons.celebration,
              title: 'Celebra los pequeños logros',
              body: 'Reconocer el avance aumenta la motivación.',
            ),
          ],
        ),
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  const _TipCard({required this.icon, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(color: AppColors.freshGrass, shape: BoxShape.circle),
            child: Icon(icon, color: AppColors.inkBlack, size: 20),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.subheading()),
                const Gap(4),
                Text(body, style: AppTypography.bodySm(color: AppColors.stoneGray)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
