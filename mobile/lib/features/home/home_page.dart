import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/router/current_tab_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../auth/presentation/auth_controller.dart';
import '../innovation/innovation_page.dart';
import '../wellness/wellness_page.dart';
import 'home_providers.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);
    final statsAsync = ref.watch(homeStatsProvider);
    final name = auth.user?.displayName ?? 'Aprendiz';

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () async => ref.invalidate(homeStatsProvider),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hola, $name 👋', style: AppTypography.heading()),
                      const Gap(4),
                      Text(
                        'Hoy es un buen día para aprender algo nuevo.',
                        style: AppTypography.bodySm(color: AppColors.stoneGray),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: AppColors.freshGrass,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    name.isNotEmpty ? name[0].toUpperCase() : '?',
                    style: AppTypography.headingSm(color: AppColors.inkBlack),
                  ),
                ),
              ],
            ),
            const Gap(24),
            const _DailyMotivationCard(),
            const Gap(20),
            statsAsync.when(
              loading: () => const _CardShell(child: SizedBox(height: 80)),
              error: (_, __) => const _CardShell(child: SizedBox(height: 80)),
              data: (stats) => _StreakCard(current: stats.currentStreak, best: stats.bestStreak),
            ),
            const Gap(16),
            _ContinueLearningCard(
              onTap: () => ref.read(currentTabProvider.notifier).set(1),
            ),
            const Gap(16),
            const Gap(8),
            Text('Explora', style: AppTypography.headingSm()),
            const Gap(12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.4,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _QuickAction(
                  label: 'Aprender',
                  icon: Icons.menu_book,
                  color: AppColors.freshGrass,
                  onTap: () => ref.read(currentTabProvider.notifier).set(1),
                ),
                _QuickAction(
                  label: 'AI Tutor',
                  icon: Icons.chat_bubble,
                  color: AppColors.skyPop,
                  onTap: () => ref.read(currentTabProvider.notifier).set(2),
                ),
                _QuickAction(
                  label: 'Bienestar',
                  icon: Icons.favorite,
                  color: AppColors.coralPop,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const WellnessPage()),
                  ),
                ),
                _QuickAction(
                  label: 'Innovación',
                  icon: Icons.lightbulb,
                  color: AppColors.sunshinePop,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const InnovationPage()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DailyMotivationCard extends ConsumerWidget {
  const _DailyMotivationCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final daily = ref.watch(dailyMotivationProvider);
    return daily.when(
      loading: () => const _CardShell(child: _LoadingDots()),
      error: (_, __) => _CardShell(
        child: Text('Sigue explorando, sigue aprendiendo 🌱', style: AppTypography.body()),
      ),
      data: (msg) => _CardShell(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('MENSAJE DEL DÍA', style: AppTypography.micro()),
            const Gap(8),
            Text(msg, style: AppTypography.headingSm()),
          ],
        ),
      ),
    );
  }
}

class _CardShell extends StatelessWidget {
  final Widget child;
  const _CardShell({required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      ),
      child: child,
    );
  }
}

class _LoadingDots extends StatelessWidget {
  const _LoadingDots();
  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        3,
        (i) => Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.only(right: 6),
          decoration: const BoxDecoration(
            color: AppColors.stoneGray,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

class _StreakCard extends StatelessWidget {
  final int current;
  final int best;
  const _StreakCard({required this.current, required this.best});

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: AppColors.coralPop,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text('$current', style: AppTypography.headingSm(color: AppColors.pureWhite)),
          ),
          const Gap(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Racha actual', style: AppTypography.bodySm(color: AppColors.stoneGray)),
                const Gap(2),
                Text(current == 1 ? '1 día seguido' : '$current días seguidos',
                    style: AppTypography.subheading()),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Mejor', style: AppTypography.bodySm(color: AppColors.stoneGray)),
              Text('$best', style: AppTypography.headingSm()),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContinueLearningCard extends StatelessWidget {
  final VoidCallback onTap;
  const _ContinueLearningCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('CONTINÚA', style: AppTypography.micro()),
          const Gap(8),
          Text('Saludos básicos', style: AppTypography.headingSm()),
          const Gap(8),
          Text('Reading · 5 ejercicios · 8 min',
              style: AppTypography.bodySm(color: AppColors.stoneGray)),
          const Gap(16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: onTap,
                  child: const Text('Empezar'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _QuickAction({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          color: AppColors.pureWhite,
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Icon(icon, color: AppColors.inkBlack, size: 22),
            ),
            Text(label, style: AppTypography.subheading()),
          ],
        ),
      ),
    );
  }
}
