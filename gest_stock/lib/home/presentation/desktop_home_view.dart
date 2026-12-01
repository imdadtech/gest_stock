import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../utils/constant.dart';
import '../../utils/formatters.dart';
import '../application/home_data.dart';
import 'widgets/common.dart';
import 'widgets/quick_actions.dart';
import 'widgets/search_widgets.dart';
import 'widgets/stock_lists.dart';
import 'widgets/summary_tiles.dart';

/// Contenu de l'accueil sur ordinateur / tablette (à droite du menu latéral).
class DesktopHomeView extends StatelessWidget {
  const DesktopHomeView({super.key, required this.data});

  final HomeData data;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final gridColumns = width >= 860 ? 4 : 2;
        final sideBySide = width >= 1000;

        final restock = RestockSection(
          alerts: data.alerts,
          onSeeAll: () => showComingSoon(context, 'Liste des alertes'),
          onOrder: (alert) => showComingSoon(context, 'Commande « ${alert.name} »'),
        );
        final movements = MovementsSection(
          movements: data.movements,
          showSource: true,
          onSeeAll: () => showComingSoon(context, 'Historique'),
        );

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _TopBar(),
              const SizedBox(height: 28),
              SummaryTiles(summary: data.summary, columns: gridColumns),
              const SizedBox(height: 28),
              const SectionHeader(title: 'Actions rapides'),
              const SizedBox(height: 8),
              QuickActionsGrid(
                columns: gridColumns,
                horizontal: true,
                onAction: (action) => showComingSoon(context, action.label),
              ),
              const SizedBox(height: 28),
              if (sideBySide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: restock),
                    const SizedBox(width: 20),
                    Expanded(child: movements),
                  ],
                )
              else ...[
                restock,
                const SizedBox(height: 28),
                movements,
              ],
            ],
          ),
        );
      },
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Bonjour',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              '${Formatters.longDate(DateTime.now())} · ${AppStrings.storeName}',
              style: const TextStyle(fontSize: 14, color: AppColors.textMuted),
            ),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 380,
              child: StockSearchField(hintText: 'Rechercher un article, une référence…'),
            ),
            const SizedBox(width: 12),
            OutlinedButton.icon(
              onPressed: () => showComingSoon(context, 'Scan'),
              icon: const Icon(Icons.qr_code_scanner_rounded, size: 20),
              label: const Text('Scanner'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.text,
                minimumSize: const Size(0, 48),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusM),
                ),
              ),
            ),
            const SizedBox(width: 12),
            FilledButton.icon(
              onPressed: () => showComingSoon(context, 'Nouvelle vente'),
              icon: const Icon(Icons.add_rounded, size: 20),
              label: const Text('Nouvelle vente'),
            ),
          ],
        ),
      ],
    );
  }
}
