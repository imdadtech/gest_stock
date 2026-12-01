# GestStock

Application Flutter de **gestion de stock pour quincaillerie** : suivi des articles, des entrées et sorties de stock, alertes de réapprovisionnement et vue d'ensemble de l'activité du jour.

L'interface s'adapte à la taille de l'écran : navigation par barre du bas sur mobile, menu latéral sur grand écran (web, macOS, Windows).

> **État du projet :** en cours de développement. Seul l'écran d'accueil est implémenté, alimenté par des données d'exemple. Les autres rubriques affichent « Bientôt disponible ».

---

## Sommaire

- [Fonctionnalités](#fonctionnalités)
- [Prérequis](#prérequis)
- [Installation](#installation)
- [Lancer l'application](#lancer-lapplication)
- [Tests et qualité](#tests-et-qualité)
- [Architecture](#architecture)
- [Design system](#design-system)
- [Feuille de route](#feuille-de-route)

---

## Fonctionnalités

### Écran d'accueil (disponible)

| Bloc | Description |
| --- | --- |
| **Résumé du jour** | Articles référencés, ventes du jour, articles en stock faible et en rupture |
| **Actions rapides** | Entrée de stock, Vente / Sortie, Nouvel article, Inventaire |
| **À réapprovisionner** | Articles sous leur seuil, avec badge *Faible* ou *Rupture* |
| **Derniers mouvements** | Historique des entrées (réception) et ventes (caisse) |
| **Recherche** | Recherche d'article par nom ou référence, bouton de scan de code-barres |

### Mise en page adaptative

- **Mobile** (largeur < 900 px) : barre de navigation inférieure avec Accueil, Articles, Mouvements, Rapports.
- **Grand écran** (largeur ≥ 900 px) : menu latéral qui ajoute la rubrique Fournisseurs et l'accès aux Paramètres.

Le seuil est défini par `AppSizes.desktopBreakpoint` dans [lib/utils/constant.dart](lib/utils/constant.dart).

---

## Prérequis

- [Flutter](https://docs.flutter.dev/get-started/install) (canal stable), avec un SDK Dart **≥ 3.12.2**
- Selon la plateforme ciblée :
  - **Web** : Google Chrome
  - **macOS** : Xcode
  - **Windows** : Visual Studio avec la charge de travail « Développement Desktop en C++ »

Vérifier l'installation :

```bash
flutter doctor
```

---

## Installation

```bash
git clone <url-du-depot>
cd gest_stock
flutter pub get
```

---

## Lancer l'application

Plateformes configurées : **web**, **macOS** et **Windows**.

```bash
# Web
flutter run -d chrome

# macOS
flutter run -d macos

# Windows
flutter run -d windows
```

Pour tester la mise en page mobile sur le web, réduire la fenêtre sous 900 px de large ou utiliser le mode appareil des outils de développement du navigateur.

### Build de production

```bash
flutter build web
flutter build macos
flutter build windows
```

Les artefacts sont générés dans le dossier `build/`.

---

## Tests et qualité

```bash
# Tests de widgets (accueil mobile et grand écran)
flutter test

# Analyse statique (règles flutter_lints)
flutter analyze

# Formatage du code
dart format lib test
```

---

## Architecture

Le code est organisé **par fonctionnalité**, puis par couche :

```
lib/
├── main.dart                       # Point d'entrée, MaterialApp et thème
├── home/                           # Fonctionnalité « Accueil »
│   ├── application/
│   │   ├── app_section.dart        # Rubriques de navigation et actions rapides
│   │   └── home_data.dart          # Modèles + HomeRepository (données d'exemple)
│   └── presentation/
│       ├── home_page.dart          # Choix mobile / grand écran et navigation
│       ├── mobile_home_view.dart
│       ├── desktop_home_view.dart
│       └── widgets/                # Composants : menu latéral, tuiles, listes, recherche…
└── utils/
    ├── app_colors.dart             # Palette de couleurs
    ├── constant.dart               # Tailles, rayons, breakpoints, libellés
    ├── formatters.dart             # Dates, heures et nombres au format français
    └── theme.dart                  # ThemeData Material 3
test/
└── widget_test.dart
```

### Source de données

Les données affichées proviennent de `HomeRepository.load()` dans [lib/home/application/home_data.dart](lib/home/application/home_data.dart), qui renvoie un jeu d'exemple statique. `HomePage` reçoit le dépôt en paramètre, ce qui permet de le remplacer plus tard par une vraie source (base locale, API…) ou par un faux dépôt dans les tests :

```dart
HomePage(repository: MonRepository())
```

### Ajouter une rubrique

Les rubriques sont déclarées dans l'énumération `AppSection` ([lib/home/application/app_section.dart](lib/home/application/app_section.dart)). L'option `onMobile` détermine si la rubrique apparaît dans la barre de navigation mobile.

---

## Design system

- **Material 3**, thème clair unique (`AppTheme.light`).
- **Couleurs** : bleu ardoise `#1F3A5F` (primaire) et orange « chantier » `#F08A3E` (accent), avec des couleurs sémantiques pour le succès, l'alerte et le danger. Voir [lib/utils/app_colors.dart](lib/utils/app_colors.dart).
- **Formats français** sans dépendance externe : `Lundi 1 décembre`, `10:42`, `1 248`. Voir [lib/utils/formatters.dart](lib/utils/formatters.dart).
- Aucune dépendance tierce en dehors de `cupertino_icons`.

---

## Feuille de route

- [ ] Gestion des articles (création, modification, fiches produit)
- [ ] Saisie des mouvements : entrées de stock et ventes
- [ ] Inventaire
- [ ] Gestion des fournisseurs et commandes de réapprovisionnement
- [ ] Rapports
- [ ] Scan de code-barres
- [ ] Notifications d'alertes de stock
- [ ] Persistance des données (base locale ou API)
- [ ] Paramètres (nom du magasin, seuils, unités)
- [ ] Support Android et iOS

---

## Licence

Projet privé, non publié sur pub.dev (`publish_to: 'none'`).
