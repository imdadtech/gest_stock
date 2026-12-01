import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/formatters.dart';
import '../../application/home_data.dart';
import 'common.dart';

/// Section « À réapprovisionner ».
class RestockSection extends StatelessWidget {
  const RestockSection({
    super.key,
    required this.alerts,
    required this.onSeeAll,
    this.onOrder,
  });

  final List<StockAlert> alerts;
  final VoidCallback onSeeAll;

  /// Si fourni, chaque ligne affiche un bouton « Commander » (grand écran).
  final ValueChanged<StockAlert>? onOrder;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: 'À réapprovisionner',
          actionLabel: 'Tout voir',
          onAction: onSeeAll,
        ),
        const SizedBox(height: 8),
        AppCard(
          child: alerts.isEmpty
              ? const _EmptyRow('Aucun article sous son seuil. Tout va bien !')
              : Column(
                  children: [
                    for (var i = 0; i < alerts.length; i++) ...[
                      if (i > 0) const Divider(),
                      _AlertRow(
                        alert: alerts[i],
                        onOrder: onOrder == null ? null : () => onOrder!(alerts[i]),
                      ),
                    ],
                  ],
                ),
        ),
      ],
    );
  }
}

class _AlertRow extends StatelessWidget {
  const _AlertRow({required this.alert, this.onOrder});

  final StockAlert alert;
  final VoidCallback? onOrder;

  @override
  Widget build(BuildContext context) {
    final isOut = alert.level == StockLevel.out;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: _TwoLines(title: alert.name, subtitle: alert.detail),
          ),
          const SizedBox(width: 12),
          _Badge(
            label: isOut ? 'Rupture' : 'Faible',
            background: isOut ? AppColors.dangerBg : AppColors.warningBg,
            foreground: isOut ? AppColors.danger : AppColors.warning,
          ),
          if (onOrder != null) ...[
            const SizedBox(width: 12),
            OutlinedButton(
              onPressed: onOrder,
              style: OutlinedButton.styleFrom(minimumSize: const Size(0, 40)),
              child: const Text('Commander'),
            ),
          ],
        ],
      ),
    );
  }
}

/// Section « Derniers mouvements ».
class MovementsSection extends StatelessWidget {
  const MovementsSection({
    super.key,
    required this.movements,
    required this.onSeeAll,
    this.showSource = false,
  });

  final List<StockMovement> movements;
  final VoidCallback onSeeAll;
  final bool showSource;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: 'Derniers mouvements',
          actionLabel: 'Historique',
          onAction: onSeeAll,
        ),
        const SizedBox(height: 8),
        AppCard(
          child: movements.isEmpty
              ? const _EmptyRow("Aucun mouvement aujourd'hui.")
              : Column(
                  children: [
                    for (var i = 0; i < movements.length; i++) ...[
                      if (i > 0) const Divider(),
                      _MovementRow(movement: movements[i], showSource: showSource),
                    ],
                  ],
                ),
        ),
      ],
    );
  }
}

class _MovementRow extends StatelessWidget {
  const _MovementRow({required this.movement, required this.showSource});

  final StockMovement movement;
  final bool showSource;

  @override
  Widget build(BuildContext context) {
    final parts = [
      movement.typeLabel,
      Formatters.time(movement.date),
      if (showSource) movement.source,
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: _TwoLines(title: movement.name, subtitle: parts.join(' · ')),
          ),
          const SizedBox(width: 12),
          Text(
            movement.signedQuantity,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: movement.isEntry ? AppColors.success : AppColors.danger,
            ),
          ),
        ],
      ),
    );
  }
}

class _TwoLines extends StatelessWidget {
  const _TwoLines({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: foreground),
      ),
    );
  }
}

class _EmptyRow extends StatelessWidget {
  const _EmptyRow(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Text(message, style: const TextStyle(color: AppColors.textMuted)),
    );
  }
}
