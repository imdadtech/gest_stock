import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/constant.dart';

/// Champ de recherche d'article (nom ou référence).
class StockSearchField extends StatelessWidget {
  const StockSearchField({
    super.key,
    this.hintText = 'Article, référence…',
    this.bordered = true,
    this.onSubmitted,
  });

  final String hintText;

  /// Sans bordure sur le bandeau bleu du mobile, avec bordure ailleurs.
  final bool bordered;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final noBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSizes.radiusM),
      borderSide: BorderSide.none,
    );
    return SizedBox(
      height: 48,
      child: TextField(
        textInputAction: TextInputAction.search,
        onSubmitted: onSubmitted,
        style: const TextStyle(fontSize: 15),
        decoration: InputDecoration(
          hintText: hintText,
          prefixIcon: const Icon(Icons.search_rounded),
          border: bordered ? null : noBorder,
          enabledBorder: bordered ? null : noBorder,
        ),
      ),
    );
  }
}

/// Bouton carré orange pour scanner un code-barres.
class ScanButton extends StatelessWidget {
  const ScanButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      onPressed: onPressed,
      tooltip: 'Scanner un code-barres',
      icon: const Icon(Icons.qr_code_scanner_rounded),
      style: IconButton.styleFrom(
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.text,
        fixedSize: const Size(48, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
        ),
      ),
    );
  }
}
