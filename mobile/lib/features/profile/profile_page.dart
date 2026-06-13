import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../auth/presentation/auth_controller.dart';
import 'profile_providers.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);
    final insights = ref.watch(insightsProvider);
    final user = auth.user;
    final initial = user?.displayName.isNotEmpty == true ? user!.displayName[0].toUpperCase() : '?';

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          Text('Perfil', style: AppTypography.headingLg()),
          const Gap(24),
          // Header
          Row(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: const BoxDecoration(
                  color: AppColors.freshGrass,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(initial, style: AppTypography.heading()),
              ),
              const Gap(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user?.displayName ?? 'Aprendiz', style: AppTypography.headingSm()),
                    Text(user?.email ?? '', style: AppTypography.bodySm(color: AppColors.stoneGray)),
                    const Gap(4),
                    _LevelPill(level: user?.level ?? 'A1'),
                  ],
                ),
              ),
            ],
          ),
          const Gap(24),

          // Stats
          Text('Tu actividad', style: AppTypography.headingSm()),
          const Gap(12),
          Row(
            children: [
              Expanded(child: _StatBlock(label: 'Racha', value: '${user?.currentStreak ?? 0}')),
              const Gap(12),
              Expanded(child: _StatBlock(label: 'Mejor', value: '${user?.bestStreak ?? 0}')),
              const Gap(12),
              Expanded(child: _StatBlock(label: 'Puntos', value: '${user?.totalPoints ?? 0}')),
            ],
          ),
          const Gap(24),

          // Strengths / weaknesses
          Text('Insights', style: AppTypography.headingSm()),
          const Gap(12),
          insights.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Completa ejercicios para ver insights.', style: AppTypography.bodySm(color: AppColors.stoneGray)),
            data: (data) => Column(
              children: [
                if (data.strengths.isNotEmpty)
                  _InsightsCard(
                    title: 'Tus fortalezas',
                    color: AppColors.freshGrass,
                    items: data.strengths,
                  ),
                if (data.weaknesses.isNotEmpty) ...[
                  const Gap(12),
                  _InsightsCard(
                    title: 'A trabajar',
                    color: AppColors.coralPop,
                    items: data.weaknesses,
                  ),
                ],
              ],
            ),
          ),
          const Gap(24),

          // Logout
          OutlinedButton(
            onPressed: () async {
              await ref.read(authControllerProvider.notifier).logout();
              if (context.mounted) context.go('/');
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.inkBlack, width: 1.5),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
              ),
            ),
            child: Text('Cerrar sesión', style: AppTypography.button()),
          ),
        ],
      ),
    );
  }
}

class _LevelPill extends StatelessWidget {
  final String level;
  const _LevelPill({required this.level});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.inkBlack,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
      ),
      child: Text('NIVEL $level', style: AppTypography.micro(color: AppColors.pureWhite)),
    );
  }
}

class _StatBlock extends StatelessWidget {
  final String label;
  final String value;
  const _StatBlock({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(), style: AppTypography.micro()),
          const Gap(4),
          Text(value, style: AppTypography.headingSm()),
        ],
      ),
    );
  }
}

class _InsightsCard extends StatelessWidget {
  final String title;
  final Color color;
  final List<dynamic> items;
  const _InsightsCard({required this.title, required this.color, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const Gap(8),
              Text(title, style: AppTypography.subheading()),
            ],
          ),
          const Gap(12),
          ...items.map((i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  Expanded(child: Text(i.category, style: AppTypography.body())),
                  Text('${i.averageScore}%', style: AppTypography.bodySm()),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
