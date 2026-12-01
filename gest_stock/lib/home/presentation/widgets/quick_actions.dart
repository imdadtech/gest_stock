import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/constant.dart';
import '../../application/app_section.dart';
import 'common.dart';

/// Grille des 4 actions rapides.
class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({
    super.key,
    required this.onAction,
    this.columns = 2,
    this.horizontal = false,
  });

  final ValueChanged<QuickAction> onAction;
  final int columns;

  /// Icône à gauche du texte (grand écran) plutôt qu'au-dessus (mobile).
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    return GridRows(
      columns: columns,
      spacing: horizontal ? 16 : 12,
      children: [
        for (final action in QuickAction.values)
          QuickActionTile(
            action: action,
            horizontal: horizontal,
            onTap: () => onAction(action),
          ),
      ],
    );
  }
}

class QuickActionTile extends StatelessWidget {
  const QuickActionTile({
    super.key,
    required this.action,
    required this.onTap,
    this.horizontal = false,
  });

  final QuickAction action;
  final VoidCallback onTap;
  final bool horizontal;

  (Color background, Color foreground) get _colors => switch (action) {
        QuickAction.stockEntry => (AppColors.successBg, AppColors.success),
        QuickAction.sale => (AppColors.stockOrangeBg, AppColors.stockOrange),
        QuickAction.newItem => (AppColors.infoBg, AppColors.primary),
        QuickAction.inventory => (AppColors.purpleBg, AppColors.purple),
      };

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = _colors;
    final radius = BorderRadius.circular(AppSizes.radiusL);

    final icon = Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSizes.radiusS),
      ),
      child: Icon(action.icon, color: fg, size: 22),
    );
    final label = Text(
      action.label,
      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
    );

    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: horizontal ? 72 : 96),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: horizontal
                ? Row(children: [icon, const SizedBox(width: 14), Expanded(child: label)])
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [icon, const SizedBox(height: 12), label],
                  ),
          ),
        ),
      ),
    );
  }
}
