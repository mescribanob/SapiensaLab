import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import 'monitoring_providers.dart';

class MonitoringPage extends ConsumerWidget {
  const MonitoringPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final heatmap = ref.watch(heatmapProvider);
    final stats = ref.watch(statsProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          Text('Progreso', style: AppTypography.headingLg()),
          const Gap(8),
          Text(
            'Tu constancia es tu superpoder. Mira lo que llevas.',
            style: AppTypography.bodyLg(color: AppColors.stoneGray),
          ),
          const Gap(24),

          // Stats grid
          stats.when(
            loading: () => const _LoadingShell(height: 120),
            error: (e, _) => _ErrorShell(message: '$e'),
            data: (s) => Row(
              children: [
                Expanded(child: _StatCard(label: 'Hoy', value: _formatDuration(s.totalSecondsToday))),
                const Gap(12),
                Expanded(child: _StatCard(label: 'Semana', value: _formatDuration(s.totalSecondsWeek))),
              ],
            ),
          ),
          const Gap(12),
          stats.when(
            loading: () => const _LoadingShell(height: 120),
            error: (e, _) => const SizedBox.shrink(),
            data: (s) => Row(
              children: [
                Expanded(child: _StatCard(label: 'Mes', value: _formatDuration(s.totalSecondsMonth))),
                const Gap(12),
                Expanded(child: _StatCard(label: 'Ejercicios', value: '${s.totalExercisesCompleted}')),
              ],
            ),
          ),

          const Gap(24),
          Text('Heatmap de actividad', style: AppTypography.headingSm()),
          const Gap(12),

          heatmap.when(
            loading: () => const _LoadingShell(height: 200),
            error: (e, _) => _ErrorShell(message: '$e'),
            data: (days) => _Heatmap(days: days),
          ),
        ],
      ),
    );
  }

  String _formatDuration(int seconds) {
    if (seconds < 60) return '${seconds}s';
    if (seconds < 3600) return '${(seconds / 60).round()} min';
    return '${(seconds / 3600).toStringAsFixed(1)} h';
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  const _StatCard({required this.label, required this.value});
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
          const Gap(8),
          Text(value, style: AppTypography.headingSm()),
        ],
      ),
    );
  }
}

class _Heatmap extends StatelessWidget {
  final List<HeatmapDay> days;
  const _Heatmap({required this.days});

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
          Text('Últimos 90 días', style: AppTypography.bodySm()),
          const Gap(12),
          Wrap(
            spacing: 3,
            runSpacing: 3,
            children: days.take(91).map((d) {
              return Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: _intensityColor(d.intensity),
                  borderRadius: BorderRadius.circular(3),
                ),
              );
            }).toList(),
          ),
          const Gap(12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text('menos', style: AppTypography.micro()),
              const Gap(6),
              for (int i = 0; i < 5; i++) ...[
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _intensityColor(i),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                if (i < 4) const Gap(3),
              ],
              const Gap(6),
              Text('más', style: AppTypography.micro()),
            ],
          ),
        ],
      ),
    );
  }

  Color _intensityColor(int i) {
    switch (i) {
      case 0:
        return AppColors.sandstone;
      case 1:
        return AppColors.freshGrass.withValues(alpha: 0.25);
      case 2:
        return AppColors.freshGrass.withValues(alpha: 0.5);
      case 3:
        return AppColors.freshGrass.withValues(alpha: 0.75);
      default:
        return AppColors.freshGrass;
    }
  }
}

class _LoadingShell extends StatelessWidget {
  final double height;
  const _LoadingShell({required this.height});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      ),
      alignment: Alignment.center,
      child: const CircularProgressIndicator(),
    );
  }
}

class _ErrorShell extends StatelessWidget {
  final String message;
  const _ErrorShell({required this.message});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      ),
      child: Text(message, style: AppTypography.bodySm(color: AppColors.coralPop)),
    );
  }
}
