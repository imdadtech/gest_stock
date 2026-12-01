import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gest_stock/main.dart';

void main() {
  testWidgets("L'accueil mobile affiche les sections principales", (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const GestStockApp());

    expect(find.text('Bonjour'), findsOneWidget);
    expect(find.text('Actions rapides'), findsOneWidget);
    expect(find.text('Entrée de stock'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Derniers mouvements'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('À réapprovisionner'), findsOneWidget);
  });

  testWidgets("L'accueil grand écran affiche le menu latéral", (tester) async {
    tester.view.physicalSize = const Size(1440, 980);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const GestStockApp());

    expect(find.text('Fournisseurs'), findsOneWidget);
    expect(find.text('Nouvelle vente'), findsOneWidget);
    expect(find.text('Articles référencés'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });
}
