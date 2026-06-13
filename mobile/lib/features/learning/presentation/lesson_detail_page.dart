import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import 'learning_providers.dart';

/// Lista de lecciones de una categoría.
class LessonDetailPage extends ConsumerWidget {
  final String lessonId; // en realidad aquí recibimos la categoría
  const LessonDetailPage({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lessons = ref.watch(lessonsByCategoryProvider(lessonId));
    return Scaffold(
      backgroundColor: AppColors.creamPaper,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.inkBlack),
          onPressed: () => context.pop(),
        ),
        title: Text(_capitalize(lessonId), style: AppTypography.headingSm()),
      ),
      body: lessons.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (list) => ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: list.length,
          separatorBuilder: (_, __) => const Gap(12),
          itemBuilder: (context, i) {
            final l = list[i];
            return _LessonCard(lesson: l);
          },
        ),
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';
}

class _LessonCard extends StatelessWidget {
  final Lesson lesson;
  const _LessonCard({required this.lesson});

  @override
  Widget build(BuildContext context) {
    final isCompleted = lesson.status == 'completed';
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
              Expanded(
                child: Text(lesson.title, style: AppTypography.subheading()),
              ),
              if (isCompleted)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.freshGrass,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                  ),
                  child: Text('HECHO', style: AppTypography.micro()),
                ),
            ],
          ),
          const Gap(8),
          Text(lesson.description, style: AppTypography.bodySm(color: AppColors.stoneGray)),
          const Gap(12),
          Row(
            children: [
              _Tag(label: 'Nivel ${lesson.difficulty}'),
              const SizedBox(width: 8),
              _Tag(label: '${lesson.durationMinutes} min'),
            ],
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  const _Tag({required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.sandstone,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
      ),
      child: Text(label, style: AppTypography.micro()),
    );
  }
}
