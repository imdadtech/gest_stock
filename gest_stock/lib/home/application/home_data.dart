/// Modèles affichés sur l'accueil + un dépôt de données d'exemple.
/// À remplacer par la vraie source (base locale, API…) plus tard.
library;

class DailySummary {
  const DailySummary({
    required this.totalItems,
    required this.salesToday,
    required this.lowStockCount,
    required this.outOfStockCount,
  });

  final int totalItems;
  final int salesToday;
  final int lowStockCount;
  final int outOfStockCount;
}

enum StockLevel { low, out }

class StockAlert {
  const StockAlert({
    required this.name,
    required this.quantity,
    required this.threshold,
    required this.unitSingular,
    required this.unitPlural,
  });

  final String name;
  final int quantity;
  final int threshold;
  final String unitSingular;
  final String unitPlural;

  StockLevel get level => quantity <= 0 ? StockLevel.out : StockLevel.low;

  /// « 3 boîtes · seuil 10 »
  String get detail =>
      '$quantity ${quantity <= 1 ? unitSingular : unitPlural} · seuil $threshold';
}

enum MovementType { entry, sale }

class StockMovement {
  const StockMovement({
    required this.name,
    required this.type,
    required this.quantity,
    required this.date,
    required this.source,
  });

  final String name;
  final MovementType type;
  final int quantity;
  final DateTime date;
  final String source;

  bool get isEntry => type == MovementType.entry;
  String get typeLabel => isEntry ? 'Entrée' : 'Vente';
  String get signedQuantity => isEntry ? '+$quantity' : '−$quantity';
}

class HomeData {
  const HomeData({
    required this.summary,
    required this.alerts,
    required this.movements,
  });

  final DailySummary summary;
  final List<StockAlert> alerts;
  final List<StockMovement> movements;
}

class HomeRepository {
  const HomeRepository();

  HomeData load() {
    final now = DateTime.now();
    DateTime at(int h, int m) => DateTime(now.year, now.month, now.day, h, m);

    return HomeData(
      summary: const DailySummary(
        totalItems: 1248,
        salesToday: 37,
        lowStockCount: 12,
        outOfStockCount: 3,
      ),
      alerts: const [
        StockAlert(
          name: 'Ciment CPJ 35 – sac 50 kg',
          quantity: 0,
          threshold: 20,
          unitSingular: 'sac',
          unitPlural: 'sacs',
        ),
        StockAlert(
          name: 'Vis à bois 4×40 – boîte de 200',
          quantity: 3,
          threshold: 10,
          unitSingular: 'boîte',
          unitPlural: 'boîtes',
        ),
        StockAlert(
          name: 'Peinture glycéro blanche 2,5 L',
          quantity: 2,
          threshold: 8,
          unitSingular: 'pot',
          unitPlural: 'pots',
        ),
        StockAlert(
          name: 'Disjoncteur 16 A',
          quantity: 5,
          threshold: 15,
          unitSingular: 'pièce',
          unitPlural: 'pièces',
        ),
      ],
      movements: [
        StockMovement(
          name: 'Tuyau PVC Ø32 – 4 m',
          type: MovementType.entry,
          quantity: 50,
          date: at(10, 42),
          source: 'Réception',
        ),
        StockMovement(
          name: 'Ampoule LED E27 9 W',
          type: MovementType.sale,
          quantity: 12,
          date: at(10, 15),
          source: 'Caisse 1',
        ),
        StockMovement(
          name: 'Fer à béton 10 mm',
          type: MovementType.sale,
          quantity: 8,
          date: at(9, 30),
          source: 'Caisse 1',
        ),
        StockMovement(
          name: 'Cadenas laiton 40 mm',
          type: MovementType.entry,
          quantity: 24,
          date: at(8, 55),
          source: 'Réception',
        ),
      ],
    );
  }
}
