import 'package:flutter/material.dart';

/// Rubriques principales de l'application.
enum AppSection {
  home('Accueil', Icons.home_outlined, Icons.home_rounded, onMobile: true),
  items('Articles', Icons.inventory_2_outlined, Icons.inventory_2, onMobile: true),
  movements('Mouvements', Icons.swap_vert_rounded, Icons.swap_vert_rounded, onMobile: true),
  suppliers('Fournisseurs', Icons.local_shipping_outlined, Icons.local_shipping, onMobile: false),
  reports('Rapports', Icons.bar_chart_outlined, Icons.bar_chart_rounded, onMobile: true);

  const AppSection(this.label, this.icon, this.selectedIcon, {required this.onMobile});

  final String label;
  final IconData icon;
  final IconData selectedIcon;

  /// Les fournisseurs ne sont accessibles que sur grand écran.
  final bool onMobile;

  static List<AppSection> get mobile =>
      values.where((s) => s.onMobile).toList();
}

/// Les 4 actions rapides de l'accueil.
enum QuickAction {
  stockEntry('Entrée de stock', Icons.download_rounded),
  sale('Vente / Sortie', Icons.shopping_cart_outlined),
  newItem('Nouvel article', Icons.add_box_outlined),
  inventory('Inventaire', Icons.fact_check_outlined);

  const QuickAction(this.label, this.icon);

  final String label;
  final IconData icon;
}
