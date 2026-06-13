import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';

/// Onboarding en 3 pasos. Tras completar, navega a /home.
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});
  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final PageController _pc = PageController();
  int _step = 0;

  String? _level;
  final Set<String> _interests = {};
  String? _availability;

  static const _levels = ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'];
  static const _interestsList = [
    'Viajar',
    'Trabajo',
    'Estudios',
    'Cultura',
    'Ocio',
    'Exámenes',
  ];
  static const _availabilities = ['Mañanas', 'Tardes', 'Noches', 'Fines de semana'];

  void _next() {
    if (_step < 2) {
      _pc.nextPage(duration: const Duration(milliseconds: 280), curve: Curves.easeOut);
    } else {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.creamPaper,
      body: SafeArea(
        child: Column(
          children: [
            // Progress dots
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: List.generate(3, (i) {
                  final active = i <= _step;
                  return Expanded(
                    child: Container(
                      height: 6,
                      margin: EdgeInsets.only(right: i < 2 ? 8 : 0),
                      decoration: BoxDecoration(
                        color: active ? AppColors.freshGrass : AppColors.sandstone,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  );
                }),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pc,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => setState(() => _step = i),
                children: [
                  _Step(
                    title: '¿Cuál es tu\nnivel de inglés?',
                    subtitle: 'Lo usaremos para recomendarte ejercicios.',
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _levels.map((l) {
                        final selected = _level == l;
                        return _ChoiceChip(
                          label: l,
                          selected: selected,
                          onTap: () => setState(() => _level = l),
                        );
                      }).toList(),
                    ),
                  ),
                  _Step(
                    title: '¿Por qué\nquieres aprender?',
                    subtitle: 'Elige 1 o más. Adaptaremos los temas.',
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _interestsList.map((i) {
                        final selected = _interests.contains(i);
                        return _ChoiceChip(
                          label: i,
                          selected: selected,
                          onTap: () => setState(() {
                            if (selected) {
                              _interests.remove(i);
                            } else {
                              _interests.add(i);
                            }
                          }),
                        );
                      }).toList(),
                    ),
                  ),
                  _Step(
                    title: '¿Cuándo\npuedes estudiar?',
                    subtitle: 'Para enviarte recordatorios amables.',
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _availabilities.map((a) {
                        final selected = _availability == a;
                        return _ChoiceChip(
                          label: a,
                          selected: selected,
                          onTap: () => setState(() => _availability = a),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _next,
                  child: Text(_step < 2 ? 'Continuar' : 'Empezar'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;
  const _Step({required this.title, required this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.heading()),
          const Gap(12),
          Text(subtitle, style: AppTypography.bodyLg(color: AppColors.stoneGray)),
          const Gap(32),
          child,
        ],
      ),
    );
  }
}

class _ChoiceChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _ChoiceChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          color: selected ? AppColors.inkBlack : AppColors.pureWhite,
          borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          border: Border.all(
            color: selected ? AppColors.inkBlack : AppColors.inkBlack,
            width: 1.5,
          ),
        ),
        child: Text(
          label,
          style: AppTypography.button(
            color: selected ? AppColors.pureWhite : AppColors.inkBlack,
          ),
        ),
      ),
    );
  }
}
