import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:scafshop/fournisseurs/panier_fournisseur.dart';
import 'package:scafshop/modeles/article_panier.dart';
import 'package:scafshop/modeles/produit.dart';
import 'package:scafshop/services/stockage_service.dart';

class FauxStockageService extends StockageService {
  List<ArticlePanier> panierSauvegarde = [];
  List<ArticlePanier> panierACharger = [];

  @override
  Future<List<ArticlePanier>> chargerPanier() async {
    return List<ArticlePanier>.from(
      panierACharger,
    );
  }

  @override
  Future<void> sauvegarderPanier(
    List<ArticlePanier> panier,
  ) async {
    panierSauvegarde = List<ArticlePanier>.from(
      panier,
    );
  }
}

void main() {
  late ProviderContainer container;
  late FauxStockageService stockage;

  final produit = Produit(
    id: 1,
    nom: 'T-shirt',
    description: 'T-shirt en coton',
    prix: 20.0,
    categorie: 'Vêtements',
    image: 'assets/images/tshirt.jpg',
  );

  final autreProduit = Produit(
    id: 2,
    nom: 'Jean',
    description: 'Jean classique',
    prix: 40.0,
    categorie: 'Vêtements',
    image: 'assets/images/jean.jpg',
  );

  setUp(() {
    stockage = FauxStockageService();

    container = ProviderContainer(
      overrides: [
        stockageServiceFournisseur.overrideWithValue(
          stockage,
        ),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  test('Le panier commence vide', () {
    final panier = container.read(
      panierFournisseur,
    );

    expect(panier, isEmpty);
  });

  test(
    'Ajouter un produit crée un article avec une quantité de 1',
    () {
      container
          .read(panierFournisseur.notifier)
          .ajouterProduit(produit);

      final panier = container.read(
        panierFournisseur,
      );

      expect(panier.length, 1);
      expect(panier.first.produit.id, 1);
      expect(panier.first.quantite, 1);
    },
  );

  test(
    'Ajouter deux fois le même produit augmente la quantité',
    () {
      final notifier = container.read(
        panierFournisseur.notifier,
      );

      notifier.ajouterProduit(produit);
      notifier.ajouterProduit(produit);

      final panier = container.read(
        panierFournisseur,
      );

      expect(panier.length, 1);
      expect(panier.first.quantite, 2);
    },
  );

  test(
    'Ajouter deux produits différents crée deux articles',
    () {
      final notifier = container.read(
        panierFournisseur.notifier,
      );

      notifier.ajouterProduit(produit);
      notifier.ajouterProduit(autreProduit);

      final panier = container.read(
        panierFournisseur,
      );

      expect(panier.length, 2);
      expect(panier[0].produit.id, 1);
      expect(panier[1].produit.id, 2);
    },
  );

  test(
    'Modifier la quantité fonctionne',
    () {
      final notifier = container.read(
        panierFournisseur.notifier,
      );

      notifier.ajouterProduit(produit);
      notifier.modifierQuantite(produit, 5);

      final panier = container.read(
        panierFournisseur,
      );

      expect(
        panier.first.quantite,
        5,
      );
    },
  );

  test(
    'Une quantité de zéro supprime le produit',
    () {
      final notifier = container.read(
        panierFournisseur.notifier,
      );

      notifier.ajouterProduit(produit);
      notifier.modifierQuantite(produit, 0);

      final panier = container.read(
        panierFournisseur,
      );

      expect(panier, isEmpty);
    },
  );

  test(
    'Supprimer un produit fonctionne',
    () {
      final notifier = container.read(
        panierFournisseur.notifier,
      );

      notifier.ajouterProduit(produit);
      notifier.ajouterProduit(autreProduit);

      notifier.supprimerProduit(produit);

      final panier = container.read(
        panierFournisseur,
      );

      expect(panier.length, 1);
      expect(panier.first.produit.id, 2);
    },
  );

  test(
    'Vider le panier supprime tous les produits',
    () {
      final notifier = container.read(
        panierFournisseur.notifier,
      );

      notifier.ajouterProduit(produit);
      notifier.ajouterProduit(autreProduit);

      notifier.viderPanier();

      final panier = container.read(
        panierFournisseur,
      );

      expect(panier, isEmpty);
    },
  );

  test(
    'Le nombre total d’articles est correct',
    () {
      final notifier = container.read(
        panierFournisseur.notifier,
      );

      notifier.ajouterProduit(produit);
      notifier.ajouterProduit(produit);
      notifier.ajouterProduit(autreProduit);

      final nombre = container.read(
        nombreArticlesPanierFournisseur,
      );

      expect(nombre, 3);
    },
  );

  test(
    'Le total du panier est correct',
    () {
      final notifier = container.read(
        panierFournisseur.notifier,
      );

      notifier.ajouterProduit(produit);
      notifier.ajouterProduit(produit);
      notifier.ajouterProduit(autreProduit);

      final total = container.read(
        totalPanierFournisseur,
      );

      expect(total, 80.0);
    },
  );
}