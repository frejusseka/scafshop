# 🛍️ Scafshop

Application e-commerce développée avec **Flutter** et **Riverpod** dans le cadre d'un projet d'apprentissage du state management.

Scafshop permet de consulter un catalogue de produits, rechercher et filtrer les produits, gérer un panier, ajouter des produits aux favoris, consulter un profil utilisateur et choisir le thème de l'application.

---

## 📱 Fonctionnalités

### 🛒 Catalogue

* Affichage des produits sous forme de grille.
* Consultation du détail d'un produit.
* Navigation entre le catalogue et la page de détail.
* Gestion des états de chargement et d'erreur.

### 🔎 Recherche, filtrage et tri

L'application permet de :

* rechercher un produit par son nom ;
* rechercher par description ;
* rechercher par catégorie ;
* filtrer par catégorie ;
* trier par nom ;
* trier par prix croissant ;
* trier par prix décroissant ;
* réinitialiser les filtres.

### 🛍️ Panier

Le panier permet de :

* ajouter un produit ;
* augmenter automatiquement la quantité lorsqu'un produit est ajouté plusieurs fois ;
* modifier la quantité ;
* supprimer un produit ;
* vider complètement le panier ;
* calculer le nombre total d'articles ;
* calculer le montant total du panier.

Le panier est également **persisté localement**.

### ❤️ Favoris

L'utilisateur peut :

* ajouter un produit aux favoris ;
* retirer un produit des favoris ;
* consulter ses produits favoris ;
* conserver ses favoris après fermeture de l'application.

Les favoris sont sauvegardés localement.

### 👤 Profil

Un profil utilisateur mock est disponible avec :

* nom ;
* adresse e-mail ;
* numéro de téléphone.

Le profil peut également être modifié via le provider correspondant.

### 🎨 Thème

L'application prend en charge :

* le thème système ;
* le thème clair ;
* le thème sombre.

Le choix du thème est sauvegardé localement.

### 📦 Commandes

Une gestion simple des commandes est également présente avec la possibilité :

* d'ajouter une commande ;
* de supprimer une commande ;
* de vider l'historique des commandes.

---

## 🏗️ Architecture

Le projet utilise une architecture en couches afin de séparer la logique métier de l'interface utilisateur.

```text
lib/
│
├── app.dart
├── main.dart
│
├── depots/
│   └── produit_depot.dart
│
├── ecrans/
│   ├── accueil_ecran.dart
│   ├── commandes_ecran.dart
│   ├── detail_produit_ecran.dart
│   ├── favoris_ecran.dart
│   ├── navigation_ecran.dart
│   ├── panier_ecran.dart
│   └── profil_ecran.dart
│
├── fournisseurs/
│   ├── commande_fournisseur.dart
│   ├── favoris_fournisseur.dart
│   ├── filtre_fournisseur.dart
│   ├── panier_fournisseur.dart
│   ├── produit_fournisseur.dart
│   ├── profil_fournisseur.dart
│   └── theme_fournisseur.dart
│
├── modeles/
│   ├── article_panier.dart
│   ├── commande.dart
│   ├── produit.dart
│   └── utilisateur.dart
│
├── navigation/
│   └── routeur.dart
│
├── services/
│   └── stockage_service.dart
│
└── widgets/
    ├── barre_recherche.dart
    ├── bouton_panier.dart
    ├── carte_produit.dart
    └── controle_produits.dart
```

### Rôle des différentes couches

#### `modeles/`

Contient les objets métier de l'application :

* `Produit`
* `ArticlePanier`
* `Commande`
* `Utilisateur`

#### `depots/`

Le dépôt est responsable de la récupération des données produits.

`ProduitDepot` fournit les données mockées utilisées par l'application.

#### `services/`

Contient les services techniques utilisés par l'application.

`StockageService` gère notamment la persistance locale avec `SharedPreferencesAsync` pour :

* les favoris ;
* le thème ;
* le panier.

#### `fournisseurs/`

Cette couche contient la logique d'état avec **Riverpod**.

Les widgets ne contiennent donc pas directement la logique métier principale.

#### `ecrans/`

Contient les différents écrans de l'application.

Les écrans utilisent les providers Riverpod pour accéder aux données et déclencher les actions.

#### `widgets/`

Contient les composants réutilisables de l'interface :

* cartes produits ;
* barre de recherche ;
* bouton panier ;
* contrôles de filtrage et de tri.

---

## 🧠 Providers Riverpod

Riverpod est utilisé comme solution de **state management** de l'application.

Le projet contient plusieurs providers distincts.

| Provider                          | Type                    | Rôle                                               |
| --------------------------------- | ----------------------- | -------------------------------------------------- |
| `produitDepotFournisseur`         | `Provider`              | Fournit le dépôt de produits                       |
| `produitsFournisseur`             | `FutureProvider`        | Charge les produits de manière asynchrone          |
| `filtreFournisseur`               | `NotifierProvider`      | Gère l'état des filtres, de la recherche et du tri |
| `produitsFiltresFournisseur`      | `Provider`              | Produit la liste filtrée et triée                  |
| `panierFournisseur`               | `NotifierProvider`      | Gère le contenu du panier                          |
| `nombreArticlesPanierFournisseur` | `Provider`              | Calcule le nombre total d'articles                 |
| `totalPanierFournisseur`          | `Provider`              | Calcule le montant total du panier                 |
| `favorisFournisseur`              | `AsyncNotifierProvider` | Gère les favoris persistés                         |
| `profilFournisseur`               | `NotifierProvider`      | Gère les informations du profil                    |
| `commandeFournisseur`             | `NotifierProvider`      | Gère les commandes                                 |
| `themeFournisseur`                | `AsyncNotifierProvider` | Gère le thème persisté                             |
| `stockageServiceFournisseur`      | `Provider`              | Fournit le service de stockage                     |

Le projet respecte donc largement l'exigence minimale de **5 providers distincts**.

---

## ⚡ Gestion des états asynchrones

Les données produits sont chargées avec un `FutureProvider` :

```dart
final produitsFournisseur =
    FutureProvider<List<Produit>>((ref) async {
  final depot = ref.watch(
    produitDepotFournisseur,
  );

  return depot.chargerProduits();
});
```

Les données asynchrones sont manipulées avec `AsyncValue`.

Dans l'interface, les différents états sont gérés avec :

```dart
produitsAsync.when(
  loading: () {
    // Affichage du chargement
  },
  error: (erreur, trace) {
    // Affichage de l'erreur
  },
  data: (produits) {
    // Affichage des données
  },
);
```

Cela permet à l'application de gérer explicitement :

* le chargement ;
* les erreurs ;
* les données disponibles.

Les favoris et le thème utilisent également `AsyncNotifier` et `AsyncValue`.

---

## 💾 Persistance locale

La persistance locale est assurée par :

**`SharedPreferencesAsync`**

Le `StockageService` centralise les opérations de stockage.

Les données persistées sont :

```text
favoris
theme
panier
```

Le service expose notamment :

```text
chargerFavoris()
sauvegarderFavoris()

chargerTheme()
sauvegarderTheme()

chargerPanier()
sauvegarderPanier()
```

Cette séparation permet aux providers de gérer la logique métier sans dépendre directement de l'implémentation du stockage.

---

## 🧪 Tests

Le projet contient des tests automatisés pour vérifier notamment :

### Panier

* panier initialement vide ;
* ajout d'un produit ;
* augmentation de la quantité ;
* ajout de plusieurs produits ;
* modification de quantité ;
* suppression ;
* vidage du panier ;
* calcul du nombre total d'articles ;
* calcul du montant total.

### Favoris

* chargement des favoris ;
* ajout ;
* suppression ;
* vérification du statut favori ;
* ajout de plusieurs favoris ;
* suppression puis ajout à nouveau.

Les tests utilisent un faux service de stockage afin d'isoler la logique métier du stockage réel.

Commande utilisée :

```bash
flutter test
```

Résultat actuel :

```text
41 tests réussis
```

---

## 🔍 Analyse statique

Le projet est également vérifié avec l'analyseur Flutter :

```bash
flutter analyze
```

L'analyse ne présente **aucune erreur**.

Le projet conserve uniquement une information stylistique concernant l'initialisation du champ dans `StockageService`.

---

## 🚀 Installation

### Prérequis

* Flutter installé ;
* Dart inclus avec Flutter ;
* un émulateur Android/iOS ou un appareil physique.

### Cloner le projet

```bash
git clone <URL_DU_REPO>
```

Puis :

```bash
cd scafshop
```

### Installer les dépendances

```bash
flutter pub get
```

### Lancer l'application

```bash
flutter run
```

### Exécuter les tests

```bash
flutter test
```

### Vérifier le code

```bash
flutter analyze
```

---

## 🛠️ Technologies utilisées

* **Flutter**
* **Dart**
* **Riverpod**
* **SharedPreferences**
* **GoRouter**
* **Flutter Test**

---

## 📚 Objectifs pédagogiques

Ce projet a été réalisé afin de mettre en pratique :

* le state management avec Riverpod ;
* les `Provider` ;
* les `FutureProvider` ;
* les `NotifierProvider` ;
* les `AsyncNotifierProvider` ;
* `AsyncValue` ;
* la séparation entre logique métier et interface ;
* l'architecture en couches ;
* la persistance locale ;
* la navigation avec GoRouter ;
* les tests automatisés Flutter.

---

## 👨‍💻 Auteur

*Fréjus Seka*

Projet réalisé dans le cadre de l'apprentissage de Flutter et de Riverpod.
