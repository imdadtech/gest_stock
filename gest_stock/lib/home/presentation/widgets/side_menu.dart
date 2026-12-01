import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/constant.dart';
import '../../application/app_section.dart';

/// Menu latéral bleu de la version grand écran.
class SideMenu extends StatelessWidget {
  const SideMenu({
    super.key,
    required this.selected,
    required this.onSelect,
    required this.onSettings,
  });

  final AppSection selected;
  final ValueChanged<AppSection> onSelect;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.sideMenuWidth,
      color: AppColors.primary,
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _Logo(),
          const SizedBox(height: 28),
          for (final section in AppSection.values)
            _MenuItem(
              icon: section == selected ? section.selectedIcon : section.icon,
              label: section.label,
              selected: section == selected,
              onTap: () => onSelect(section),
            ),
          const Spacer(),
          _MenuItem(
            icon: Icons.settings_outlined,
            label: 'Paramètres',
            selected: false,
            onTap: onSettings,
          ),
        ],
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(AppSizes.radiusS),
            ),
            child: const Icon(Icons.handyman_rounded, color: AppColors.text, size: 20),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              AppStrings.appName,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? Colors.white : AppColors.onPrimaryNav;
    final radius = BorderRadius.circular(AppSizes.radiusS);
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? Colors.white.withValues(alpha: 0.14) : Colors.transparent,
          borderRadius: radius,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            hoverColor: Colors.white.withValues(alpha: 0.08),
            child: SizedBox(
              height: 44,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Icon(icon, color: color, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        label,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: color,
                          fontSize: 15,
                          fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
