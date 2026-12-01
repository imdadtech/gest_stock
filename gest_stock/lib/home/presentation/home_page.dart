import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/constant.dart';
import '../application/app_section.dart';
import '../application/home_data.dart';
import 'desktop_home_view.dart';
import 'mobile_home_view.dart';
import 'widgets/common.dart';
import 'widgets/side_menu.dart';

/// Écran principal : barre du bas sur mobile, menu latéral sur grand écran.
class HomePage extends StatefulWidget {
  const HomePage({super.key, this.repository = const HomeRepository()});

  final HomeRepository repository;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeData _data = widget.repository.load();
  AppSection _section = AppSection.home;

  void _select(AppSection section) => setState(() => _section = section);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= AppSizes.desktopBreakpoint;
        return isDesktop ? _buildDesktop() : _buildMobile();
      },
    );
  }

  Widget _buildMobile() {
    final sections = AppSection.mobile;
    // Une rubrique absente sur mobile (Fournisseurs) ramène sur l'accueil.
    final section = sections.contains(_section) ? _section : AppSection.home;

    return Scaffold(
      body: section == AppSection.home
          ? MobileHomeView(data: _data)
          : SafeArea(child: _ComingSoonView(section: section)),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: NavigationBar(
          selectedIndex: sections.indexOf(section),
          onDestinationSelected: (i) => _select(sections[i]),
          destinations: [
            for (final s in sections)
              NavigationDestination(
                icon: Icon(s.icon),
                selectedIcon: Icon(s.selectedIcon),
                label: s.label,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktop() {
    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Builder(
            builder: (context) => SideMenu(
              selected: _section,
              onSelect: _select,
              onSettings: () => showComingSoon(context, 'Paramètres'),
            ),
          ),
          Expanded(
            child: _section == AppSection.home
                ? DesktopHomeView(data: _data)
                : _ComingSoonView(section: _section),
          ),
        ],
      ),
    );
  }
}

/// Écran provisoire pour les rubriques pas encore développées.
class _ComingSoonView extends StatelessWidget {
  const _ComingSoonView({required this.section});

  final AppSection section;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(section.icon, size: 48, color: AppColors.textMuted),
          const SizedBox(height: 12),
          Text(
            section.label,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          const Text(
            'Bientôt disponible',
            style: TextStyle(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
