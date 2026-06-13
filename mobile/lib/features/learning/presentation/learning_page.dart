import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import 'learning_providers.dart';

class LearningPage extends ConsumerWidget {
  const LearningPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          Text('Aprender', style: AppTypography.headingLg()),
          const Gap(8),
          Text(
            'Elige una categoría y empieza a practicar.',
            style: AppTypography.bodyLg(color: AppColors.stoneGray),
          ),
          const Gap(24),
          categories.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => Padding(
              padding: const EdgeInsets.all(20),
              child: Text('No se han podido cargar las categorías.\n$e',
                  style: AppTypography.body(color: AppColors.coralPop)),
            ),
            data: (cats) => Column(
              children: cats.map((c) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _CategoryCard(category: c),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final CategorySummary category;
  const _CategoryCard({required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('/lesson/${category.category}');
      },
      child: Container(
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          color: AppColors.pureWhite,
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: _colorFor(category.category),
                shape: BoxShape.circle,
              ),
              child: Icon(_iconFor(category.category), color: AppColors.inkBlack, size: 28),
            ),
            const Gap(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_labelFor(category.category), style: AppTypography.subheading()),
                  const Gap(6),
                  _ProgressBar(value: category.progressPercentage / 100),
                  const Gap(6),
                  Text(
                    '${category.completedLessons}/${category.totalLessons} lecciones',
                    style: AppTypography.caption(),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward, color: AppColors.inkBlack),
          ],
        ),
      ),
    );
  }

  Color _colorFor(String cat) {
    switch (cat) {
      case 'reading':
        return AppColors.freshGrass;
      case 'listening':
        return AppColors.skyPop;
      case 'grammar':
        return AppColors.coralPop;
      case 'vocabulary':
        return AppColors.sunshinePop;
      case 'writing':
        return AppColors.sandstone;
    }
    return AppColors.freshGrass;
  }

  IconData _iconFor(String cat) {
    switch (cat) {
      case 'reading':
        return Icons.menu_book;
      case 'listening':
        return Icons.headphones;
      case 'grammar':
        return Icons.translate;
      case 'vocabulary':
        return Icons.abc;
      case 'writing':
        return Icons.edit;
    }
    return Icons.school;
  }

  String _labelFor(String cat) {
    switch (cat) {
      case 'reading':
        return 'Reading';
      case 'listening':
        return 'Listening';
      case 'grammar':
        return 'Grammar';
      case 'vocabulary':
        return 'Vocabulary';
      case 'writing':
        return 'Writing';
    }
    return cat;
  }
}

class _ProgressBar extends StatelessWidget {
  final double value;
  const _ProgressBar({required this.value});
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: LinearProgressIndicator(
        value: value,
        minHeight: 8,
        backgroundColor: AppColors.sandstone,
        valueColor: const AlwaysStoppedAnimation(AppColors.freshGrass),
      ),
    );
  }
}
