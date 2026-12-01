import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../utils/app_colors.dart';
import '../../utils/constant.dart';
import '../../utils/formatters.dart';
import '../application/home_data.dart';
import 'widgets/common.dart';
import 'widgets/quick_actions.dart';
import 'widgets/search_widgets.dart';
import 'widgets/stock_lists.dart';
import 'widgets/summary_tiles.dart';

/// Contenu de l'accueil sur téléphone.
class MobileHomeView extends StatelessWidget {
  const MobileHomeView({super.key, required this.data});

  final HomeData data;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _MobileHeader(alertCount: data.alerts.length),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SectionHeader(title: 'Actions rapides'),
                const SizedBox(height: 8),
                QuickActionsGrid(
                  onAction: (action) => showComingSoon(context, action.label),
                ),
                const SizedBox(height: 24),
                const SectionHeader(title: "Aujourd'hui"),
                const SizedBox(height: 8),
                SummaryTiles(summary: data.summary, compact: true),
                const SizedBox(height: 24),
                RestockSection(
                  alerts: data.alerts,
                  onSeeAll: () => showComingSoon(context, 'Liste des alertes'),
                ),
                const SizedBox(height: 24),
                MovementsSection(
                  movements: data.movements,
                  onSeeAll: () => showComingSoon(context, 'Historique'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileHeader extends StatelessWidget {
  const _MobileHeader({required this.alertCount});

  final int alertCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Formatters.longDate(DateTime.now()),
                          style: const TextStyle(fontSize: 13, color: AppColors.onPrimaryMuted),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Bonjour',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          AppStrings.storeName,
                          style: TextStyle(fontSize: 14, color: AppColors.onPrimaryMuted),
                        ),
                      ],
                    ),
                  ),
                  _NotificationButton(count: alertCount),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Expanded(child: StockSearchField(bordered: false)),
                  const SizedBox(width: 10),
                  ScanButton(onPressed: () => showComingSoon(context, 'Scan')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => showComingSoon(context, 'Notifications'),
      tooltip: 'Notifications ($count alertes)',
      style: IconButton.styleFrom(
        backgroundColor: Colors.white.withValues(alpha: 0.12),
        foregroundColor: Colors.white,
        fixedSize: const Size(44, 44),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
        ),
      ),
      icon: Badge(
        isLabelVisible: count > 0,
        backgroundColor: AppColors.accent,
        smallSize: 9,
        child: const Icon(Icons.notifications_none_rounded),
      ),
    );
  }
}
