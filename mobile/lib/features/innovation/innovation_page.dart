import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import 'innovation_providers.dart';

class InnovationPage extends ConsumerWidget {
  const InnovationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final techniques = ref.watch(techniquesProvider);
    return Scaffold(
      backgroundColor: AppColors.creamPaper,
      appBar: AppBar(
        title: Text('Innovación', style: AppTypography.headingSm()),
      ),
      body: SafeArea(
        child: techniques.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('$e')),
          data: (list) => ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: list.length,
            separatorBuilder: (_, __) => const Gap(12),
            itemBuilder: (context, i) {
              final t = list[i];
              return _TechniqueCard(technique: t);
            },
          ),
        ),
      ),
    );
  }
}

class _TechniqueCard extends StatelessWidget {
  final StudyTechnique technique;
  const _TechniqueCard({required this.technique});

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
          Text(technique.title, style: AppTypography.subheading()),
          const Gap(8),
          Text(technique.shortSummary, style: AppTypography.bodySm(color: AppColors.stoneGray)),
          if (technique.reference != null) ...[
            const Gap(8),
            Text(technique.reference!, style: AppTypography.micro()),
          ],
        ],
      ),
    );
  }
}
