import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/router/current_tab_provider.dart';
import '../../core/theme/app_colors.dart';
import '../home/home_page.dart';
import '../learning/presentation/learning_page.dart';
import '../ai_tutor/ai_tutor_page.dart';
import '../monitoring/monitoring_page.dart';
import '../profile/profile_page.dart';

/// Shell con bottom navigation flotante (pill blanco sobre cream canvas).
class MainShell extends ConsumerWidget {
  final Widget? child;
  final int? tab;
  const MainShell({super.key, this.child, this.tab});

  static const _pages = [
    HomePage(),
    LearningPage(),
    AiTutorPage(),
    MonitoringPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final int currentIndex = (tab ?? ref.watch(currentTabProvider));
    final int idx = currentIndex < 0
        ? 0
        : currentIndex >= _pages.length
            ? _pages.length - 1
            : currentIndex;
    return Scaffold(
      backgroundColor: AppColors.creamPaper,
      body: child ?? _pages[idx],
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.pureWhite,
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: AppColors.inkBlack, width: 1.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_outlined,
                activeIcon: Icons.home,
                label: 'Inicio',
                selected: currentIndex == 0,
                onTap: () => ref.read(currentTabProvider.notifier).set(0),
              ),
              _NavItem(
                icon: Icons.menu_book_outlined,
                activeIcon: Icons.menu_book,
                label: 'Aprender',
                selected: currentIndex == 1,
                onTap: () => ref.read(currentTabProvider.notifier).set(1),
              ),
              _NavItem(
                icon: Icons.chat_bubble_outline,
                activeIcon: Icons.chat_bubble,
                label: 'Tutor',
                selected: currentIndex == 2,
                onTap: () => ref.read(currentTabProvider.notifier).set(2),
              ),
              _NavItem(
                icon: Icons.show_chart_outlined,
                activeIcon: Icons.show_chart,
                label: 'Progreso',
                selected: currentIndex == 3,
                onTap: () => ref.read(currentTabProvider.notifier).set(3),
              ),
              _NavItem(
                icon: Icons.person_outline,
                activeIcon: Icons.person,
                label: 'Perfil',
                selected: currentIndex == 4,
                onTap: () => ref.read(currentTabProvider.notifier).set(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: selected ? AppColors.freshGrass : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Icon(
                selected ? activeIcon : icon,
                size: 20,
                color: AppColors.inkBlack,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: AppColors.inkBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Variante de MainShell con tab forzado (usado por rutas dentro del shell).
class MainShellTab extends StatelessWidget {
  final int tab;
  const MainShellTab({super.key, required this.tab});
  @override
  Widget build(BuildContext context) => MainShell(tab: tab);
}
