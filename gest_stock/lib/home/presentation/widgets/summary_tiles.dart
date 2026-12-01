import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/constant.dart';
import '../../../utils/formatters.dart';
import '../../application/home_data.dart';
import 'common.dart';

enum SummaryTone { neutral, warning, danger }

/// Chiffres clés du jour. [compact] = 3 tuiles (mobile), sinon 4 tuiles.
class SummaryTiles extends StatelessWidget {
  const SummaryTiles({
    super.key,
    required this.summary,
    this.compact = false,
    this.columns = 4,
  });

  final DailySummary summary;
  final bool compact;
  final int columns;

  @override
  Widget build(BuildContext context) {
    final tiles = [
      if (!compact)
        SummaryTile(
          label: 'Articles référencés',
          value: summary.totalItems,
          large: true,
        ),
      SummaryTile(
        label: compact ? 'Ventes' : 'Ventes du jour',
        value: summary.salesToday,
        large: !compact,
      ),
      SummaryTile(
        label: 'Stock faible',
        value: summary.lowStockCount,
        tone: SummaryTone.warning,
        large: !compact,
      ),
      SummaryTile(
        label: 'Ruptures',
        value: summary.outOfStockCount,
        tone: SummaryTone.danger,
        large: !compact,
      ),
    ];
    return GridRows(
      columns: compact ? 3 : columns,
      spacing: compact ? 10 : 16,
      children: tiles,
    );
  }
}

class SummaryTile extends StatelessWidget {
  const SummaryTile({
    super.key,
    required this.label,
    required this.value,
    this.tone = SummaryTone.neutral,
    this.large = false,
  });

  final String label;
  final int value;
  final SummaryTone tone;

  /// Grand format : libellé au-dessus, chiffre plus gros.
  final bool large;

  @override
  Widget build(BuildContext context) {
    final (bg, border, fg, labelColor) = switch (tone) {
      SummaryTone.neutral =>
        (AppColors.surface, AppColors.border, AppColors.text, AppColors.textMuted),
      SummaryTone.warning =>
        (AppColors.warningBg, AppColors.warningBorder, AppColors.warning, AppColors.warning),
      SummaryTone.danger =>
        (AppColors.dangerBg, AppColors.dangerBorder, AppColors.danger, AppColors.danger),
    };

    final valueText = Text(
      Formatters.thousands(value),
      style: TextStyle(
        fontSize: large ? 32 : 24,
        fontWeight: FontWeight.w600,
        color: fg,
        height: 1.1,
      ),
    );
    final labelText = Text(
      label,
      style: TextStyle(fontSize: large ? 14 : 12, color: labelColor),
    );

    return MergeSemantics(
      child: Container(
        padding: large
            ? const EdgeInsets.all(20)
            : const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: bg,
          border: Border.all(color: border),
          borderRadius: BorderRadius.circular(large ? AppSizes.radiusL : 14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: large
              ? [labelText, const SizedBox(height: 6), valueText]
              : [valueText, const SizedBox(height: 4), labelText],
        ),
      ),
    );
  }
}
