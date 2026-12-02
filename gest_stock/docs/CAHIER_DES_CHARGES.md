# Cahier des charges — Application desktop de gestion de stock pour quincaillerie

**Projet :** gest_stock
**Version du document :** 1.0 — 02/12/2026
**Plateformes cibles :** macOS, Windows, Linux (application desktop, technologie Flutter)

---

## 1. Contexte et objectifs

### 1.1 Contexte
Une quincaillerie gère plusieurs milliers de références très hétérogènes (visserie, outillage, plomberie, électricité, peinture, matériaux, etc.), vendues à l'unité, au poids, au mètre ou au litre. Le suivi se fait souvent sur papier ou tableur, ce qui provoque des ruptures de stock, des erreurs d'inventaire et un manque de visibilité sur la rentabilité.

### 1.2 Objectifs
- Connaître en temps réel le stock de chaque article.
- Réduire les ruptures et le sur-stockage grâce aux alertes et aux suggestions de réapprovisionnement.
- Accélérer la vente au comptoir et la saisie des entrées de marchandises.
- Suivre les achats, les ventes, les marges et les mouvements de caisse.
- Fonctionner **sans connexion internet** (usage local prioritaire).

### 1.3 Périmètre
Inclus : stock, articles, fournisseurs, clients, achats, ventes/facturation, inventaire, statistiques, utilisateurs et droits.
Exclus (v1) : e-commerce, comptabilité complète, paie, paiement bancaire intégré (TPE).

---

## 2. Utilisateurs et rôles

| Rôle | Description | Droits principaux |
|---|---|---|
| Administrateur / Gérant | Propriétaire du magasin | Accès total, paramètres, utilisateurs, statistiques, prix d'achat |
| Magasinier | Gère réceptions et inventaires | Articles, entrées/sorties de stock, inventaire |
| Vendeur / Caissier | Vente au comptoir | Ventes, clients, consultation du stock (sans prix d'achat) |
| Comptable (optionnel) | Suivi financier | Lecture des ventes, achats, exports |

---

## 3. Spécifications fonctionnelles

### 3.1 Gestion des articles (catalogue)
- Fiche article : référence interne, code-barres (EAN/code interne), désignation, description, photo, catégorie / sous-catégorie, marque, fournisseur principal, emplacement (rayon, allée, étagère).
- Prix d'achat, prix de vente HT/TTC, taux de TVA, marge calculée automatiquement.
- **Unités multiples** : pièce, boîte, carton, kg, mètre, litre ; conversion entre unité d'achat et unité de vente (ex. achat par carton de 100, vente à la pièce).
- Vente au poids / à la coupe (câble, chaîne, tuyau) avec quantités décimales.
- Seuil d'alerte, stock minimum, stock maximum.
- Articles composés / kits (ex. kit plomberie) et articles de substitution.
- Variantes (taille, couleur, diamètre) rattachées à un article parent.
- Activation / archivage d'un article (sans suppression de l'historique).
- Import / export CSV et Excel du catalogue ; import initial en masse.
- Génération et impression d'étiquettes code-barres et d'étiquettes de prix.

### 3.2 Gestion du stock
- Stock en temps réel par article et par emplacement / dépôt (magasin, réserve, dépôt externe).
- Mouvements : entrée (réception), sortie (vente), ajustement, casse / perte / vol, retour client, retour fournisseur, transfert entre dépôts.
- Historique complet et horodaté de chaque mouvement (utilisateur, motif, document associé).
- Alertes automatiques : stock bas, rupture, surstock, articles dormants (sans mouvement depuis N jours).
- Valorisation du stock (coût moyen pondéré, option FIFO).
- Suivi par lot / date de péremption pour les produits concernés (peintures, colles, produits chimiques).
- **Inventaire** : inventaire tournant ou général, saisie manuelle ou par scan, calcul des écarts, validation et génération des ajustements.

### 3.3 Fournisseurs et approvisionnement
- Fiche fournisseur : coordonnées, conditions de paiement, délais de livraison, catalogue de prix.
- Bons de commande fournisseur : création, envoi (PDF / e-mail), suivi (brouillon, envoyé, partiellement reçu, reçu, annulé).
- Suggestions automatiques de commande basées sur les seuils et les ventes passées.
- Réception de marchandises : rapprochement avec le bon de commande, réception partielle, mise à jour du stock et du prix d'achat.
- Suivi des factures fournisseurs et des dettes.

### 3.4 Clients
- Fiches clients : particuliers et professionnels (artisans, entreprises) ; coordonnées, numéro fiscal.
- Tarifs différenciés par catégorie de client (particulier, artisan, revendeur) et remises.
- Historique d'achats, encours et crédit client (vente à crédit / compte client), relances.
- Plafond de crédit par client.

### 3.5 Ventes et comptoir
- Interface de **caisse rapide** : recherche par nom, référence ou scan code-barres, ajout au panier en quelques clics, raccourcis clavier.
- Devis, bons de commande client, bons de livraison, factures, avoirs.
- Transformation devis → facture en un clic.
- Remises (ligne ou global), modes de paiement multiples (espèces, mobile money, chèque, virement, crédit), paiement partiel.
- Impression de tickets (imprimante thermique) et factures A4 ; export PDF.
- Vente suspendue / reprise de panier.
- Gestion de la caisse : ouverture, clôture, fond de caisse, écarts, journal de caisse.
- Retours et échanges avec remise en stock ou mise au rebut.

### 3.6 Tableau de bord et statistiques
- Indicateurs du jour / semaine / mois : chiffre d'affaires, marge, nombre de ventes, panier moyen.
- Valeur du stock, articles en rupture, articles sous le seuil.
- Top des articles et catégories les plus vendus ; articles à faible rotation.
- Taux de rotation du stock, analyse ABC.
- Évolution des ventes (graphiques), comparaison entre périodes.
- Exports CSV / Excel / PDF de tous les rapports.

### 3.7 Administration et paramètres
- Informations du magasin (nom, logo, adresse, numéro fiscal, mentions légales).
- Gestion des utilisateurs, rôles et permissions.
- Paramétrage de la TVA, des devises, des unités, des catégories, des modes de paiement.
- Numérotation configurable des documents.
- Journal d'audit (qui a fait quoi et quand).
- Sauvegarde / restauration des données, locale et vers un support externe ou le cloud (optionnel).

---

## 4. Spécifications techniques

### 4.1 Architecture
- Application desktop multiplateforme développée avec **Flutter** (macOS, Windows, Linux).
- Architecture en couches (présentation, domaine, données) ; gestion d'état centralisée.
- Interface adaptative (desktop en priorité, vue mobile secondaire déjà amorcée dans le projet).

### 4.2 Données
- Base de données **locale** relationnelle (SQLite via Drift ou équivalent) pour un fonctionnement hors ligne.
- Synchronisation optionnelle vers un serveur / cloud (PostgreSQL) pour le multi-postes et la sauvegarde — conçue dès le départ (identifiants UUID, horodatage de modification, gestion des conflits).
- Transactions atomiques pour toute opération touchant le stock.

### 4.3 Matériel et périphériques
- Lecteur de codes-barres USB / Bluetooth (mode clavier).
- Imprimante de tickets thermique (ESC/POS) et imprimante d'étiquettes.
- Tiroir-caisse relié à l'imprimante.
- Imprimante standard A4 pour les factures.

### 4.4 Sécurité
- Authentification par identifiant et mot de passe (hachés), verrouillage de session automatique.
- Contrôle d'accès par rôle ; masquage des prix d'achat selon les droits.
- Chiffrement de la base et des sauvegardes (recommandé).
- Traçabilité des actions sensibles (suppression, ajustement de stock, remise).

---

## 5. Exigences non fonctionnelles

| Domaine | Exigence |
|---|---|
| Performance | Recherche d'article < 300 ms sur 50 000 références ; ajout au panier instantané ; démarrage < 5 s |
| Disponibilité | Fonctionnement 100 % hors ligne ; aucune perte de données en cas de coupure de courant |
| Ergonomie | Prise en main < 1 h pour un vendeur ; raccourcis clavier ; interface lisible en magasin ; libellés en français (langues additionnelles possibles) |
| Fiabilité | Sauvegarde automatique quotidienne ; restauration testée |
| Maintenabilité | Code documenté, tests unitaires et de widgets sur les règles métier (stock, prix, TVA) |
| Évolutivité | Ajout de postes de caisse, de dépôts et d'une synchronisation cloud sans refonte |
| Conformité | Respect de la réglementation fiscale locale sur la facturation et la conservation des documents |
| Portabilité | Installateurs dédiés par OS (.dmg, .exe/.msi, .AppImage/.deb) |

---

## 6. Modèle de données (entités principales)

`Article`, `Variante`, `Catégorie`, `Unité`, `Emplacement / Dépôt`, `MouvementStock`, `Lot`, `Fournisseur`, `CommandeFournisseur` (+ lignes), `Réception`, `Client`, `Devis`, `Vente / Facture` (+ lignes), `Paiement`, `Avoir`, `Caisse / SessionCaisse`, `Utilisateur`, `Rôle`, `JournalAudit`, `Paramètre`.

Relations clés : un article possède plusieurs mouvements de stock ; le stock courant est dérivé des mouvements (ou maintenu par triggers/transactions) ; une vente génère des mouvements de sortie ; une réception génère des mouvements d'entrée.

---

## 7. Règles de gestion

- RG1 : le stock d'un article ne peut devenir négatif que si le paramètre « vente sans stock » est activé.
- RG2 : tout changement de stock passe par un mouvement tracé ; aucune modification directe de la quantité.
- RG3 : un document validé (facture, réception) n'est plus modifiable ; il se corrige par avoir ou mouvement inverse.
- RG4 : le prix de vente ne peut être inférieur au prix d'achat sans permission spécifique.
- RG5 : une alerte est émise quand stock ≤ seuil d'alerte.
- RG6 : le coût moyen pondéré est recalculé à chaque réception.
- RG7 : les remises au-delà d'un pourcentage défini nécessitent la validation d'un administrateur.

---

## 8. Parcours utilisateur clés

1. **Vente au comptoir** : scan / recherche → panier → remise éventuelle → paiement → ticket → décrément du stock.
2. **Réception fournisseur** : ouverture du bon de commande → saisie / scan des quantités reçues → écarts → validation → entrée en stock.
3. **Inventaire** : création de la session → comptage → analyse des écarts → validation → ajustements.
4. **Réapprovisionnement** : liste des articles sous seuil → génération de bons de commande par fournisseur → envoi.

---

## 9. Planning et livrables

### 9.1 Phases proposées

| Phase | Contenu | Durée indicative |
|---|---|---|
| 0 — Cadrage | Validation du cahier des charges, maquettes | 2 semaines |
| 1 — MVP | Articles, stock, mouvements, alertes, utilisateurs, base locale | 6 semaines |
| 2 — Ventes | Caisse, factures, tickets, clients, paiements | 6 semaines |
| 3 — Achats | Fournisseurs, commandes, réceptions, inventaire | 4 semaines |
| 4 — Pilotage | Tableau de bord, rapports, exports, étiquettes | 3 semaines |
| 5 — Finalisation | Sauvegardes, installateurs, tests terrain, formation | 3 semaines |
| 6 — Évolutions | Synchronisation multi-postes / cloud | selon besoin |

### 9.2 Livrables
- Application installable pour chaque OS cible.
- Code source documenté et dépôt versionné.
- Documentation utilisateur et guide d'installation.
- Jeu de données de démonstration et procédure d'import.
- Session de formation du personnel.

---

## 10. Critères de recette

- Toutes les fonctionnalités de priorité « Must » (voir §11) sont opérationnelles.
- Test en conditions réelles de 2 semaines sans perte de données ni incohérence de stock.
- Écart d'inventaire entre stock théorique et stock compté après import et utilisation < 1 %.
- Les temps de réponse du §5 sont respectés.
- Sauvegarde et restauration vérifiées.

---

## 11. Priorisation (MoSCoW)

| Priorité | Fonctionnalités |
|---|---|
| **Must** | Catalogue, mouvements de stock, alertes de seuil, caisse et factures, clients, fournisseurs, réceptions, inventaire, utilisateurs et rôles, sauvegarde, mode hors ligne |
| **Should** | Unités multiples et conversions, tarifs par type de client, bons de commande, tableau de bord, impression d'étiquettes, import/export CSV |
| **Could** | Lots et péremption, kits, analyse ABC, multi-dépôts, crédit client avancé |
| **Won't (v1)** | E-commerce, comptabilité complète, TPE intégré, application mobile dédiée |

---

## 12. Risques et points d'attention

| Risque | Mitigation |
|---|---|
| Qualité du catalogue initial (doublons, références manquantes) | Outil d'import avec contrôles et nettoyage préalable |
| Résistance au changement du personnel | Formation, interface simple, période d'utilisation en parallèle |
| Compatibilité des périphériques (imprimantes, lecteurs) | Tests matériels dès la phase 2, liste de matériel recommandé |
| Perte de données | Sauvegardes automatiques, transactions, tests de restauration |
| Évolution vers le multi-postes | Modèle de données prévu pour la synchronisation dès le départ |

---

## 13. Questions ouvertes à valider avec le client

1. Nombre approximatif de références et de postes de caisse ?
2. Un seul magasin ou plusieurs dépôts ?
3. Réglementation fiscale et format de facture imposés (pays) ?
4. Devise(s), taux de TVA, modes de paiement locaux (mobile money, etc.) ?
5. Matériel existant (imprimantes, lecteurs, tiroir-caisse) ?
6. Reprise de données : source actuelle (Excel, autre logiciel) ?
7. Besoin d'accès à distance ou de synchronisation cloud dès la v1 ?
