import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:scafshop/fournisseurs/filtre_fournisseur.dart';
import 'package:scafshop/fournisseurs/produit_fournisseur.dart';
import 'package:scafshop/modeles/produit.dart';

void main() {
  final produits = [
    const Produit(
      id: 1,
      nom: 'T-shirt',
      description: 'T-shirt en coton',
      prix: 20.0,
      categorie: 'Vêtements',
      image: 'assets/images/tshirt.jpg',
    ),
    const Produit(
      id: 2,
      nom: 'Jean',
      description: 'Jean classique bleu',
      prix: 50.0,
      categorie: 'Vêtements',
      image: 'assets/images/jean.jpg',
    ),
    const Produit(
      id: 3,
      nom: 'Casquette',
      description: 'Casquette noire',
      prix: 15.0,
      categorie: 'Accessoires',
      image: 'assets/images/casquette.jpg',
    ),
    const Produit(
      id: 4,
      nom: 'Sac',
      description: 'Sac à dos pratique',
      prix: 35.0,
      categorie: 'Accessoires',
      image: 'assets/images/sac.jpg',
    ),
  ];

  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer(
      overrides: [
        produitsFournisseur.overrideWith(
          (ref) async => produits,
        ),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  Future<List<Produit>> lireProduitsFiltres() async {
    await container.read(produitsFournisseur.future);

    final resultatAsync =
        container.read(produitsFiltresFournisseur);

    return resultatAsync.requireValue;
  }

  test('Les produits sont triés par nom par défaut', () async {
    final resultat = await lireProduitsFiltres();

    expect(
      resultat.map((produit) => produit.nom).toList(),
      [
        'Casquette',
        'Jean',
        'Sac',
        'T-shirt',
      ],
    );
  });

  test('La recherche fonctionne avec le nom', () async {
    container
        .read(filtreFournisseur.notifier)
        .modifierRecherche('Jean');

    final resultat = await lireProduitsFiltres();

    expect(resultat.length, 1);
    expect(resultat.first.nom, 'Jean');
  });

  test('La recherche fonctionne avec la description', () async {
    container
        .read(filtreFournisseur.notifier)
        .modifierRecherche('coton');

    final resultat = await lireProduitsFiltres();

    expect(resultat.length, 1);
    expect(resultat.first.nom, 'T-shirt');
  });

  test('La recherche fonctionne avec la catégorie', () async {
    container
        .read(filtreFournisseur.notifier)
        .modifierRecherche('Accessoires');

    final resultat = await lireProduitsFiltres();

    expect(resultat.length, 2);

    expect(
      resultat.map((produit) => produit.nom).toList(),
      [
        'Casquette',
        'Sac',
      ],
    );
  });

  test('La recherche ne dépend pas des majuscules', () async {
    container
        .read(filtreFournisseur.notifier)
        .modifierRecherche('JEAN');

    final resultat = await lireProduitsFiltres();

    expect(resultat.length, 1);
    expect(resultat.first.nom, 'Jean');
  });

  test('Le filtre par catégorie fonctionne', () async {
    container
        .read(filtreFournisseur.notifier)
        .modifierCategorie('Vêtements');

    final resultat = await lireProduitsFiltres();

    expect(resultat.length, 2);

    expect(
      resultat.map((produit) => produit.nom).toList(),
      [
        'Jean',
        'T-shirt',
      ],
    );
  });

  test('La suppression du filtre de catégorie fonctionne', () async {
    final notifier = container.read(
      filtreFournisseur.notifier,
    );

    notifier.modifierCategorie('Vêtements');
    notifier.modifierCategorie(null);

    final resultat = await lireProduitsFiltres();

    expect(resultat.length, 4);
  });

  test('Le tri par prix croissant fonctionne', () async {
    container
        .read(filtreFournisseur.notifier)
        .modifierTri(TypeTri.prixCroissant);

    final resultat = await lireProduitsFiltres();

    expect(
      resultat.map((produit) => produit.prix).toList(),
      [
        15.0,
        20.0,
        35.0,
        50.0,
      ],
    );
  });

  test('Le tri par prix décroissant fonctionne', () async {
    container
        .read(filtreFournisseur.notifier)
        .modifierTri(TypeTri.prixDecroissant);

    final resultat = await lireProduitsFiltres();

    expect(
      resultat.map((produit) => produit.prix).toList(),
      [
        50.0,
        35.0,
        20.0,
        15.0,
      ],
    );
  });

  test('La combinaison recherche et catégorie fonctionne', () async {
    container
        .read(filtreFournisseur.notifier)
        .modifierRecherche('noir');

    container
        .read(filtreFournisseur.notifier)
        .modifierCategorie('Accessoires');

    final resultat = await lireProduitsFiltres();

    expect(resultat.length, 1);
    expect(resultat.first.nom, 'Casquette');
  });

  test('La réinitialisation remet les filtres par défaut', () async {
    final notifier = container.read(
      filtreFournisseur.notifier,
    );

    notifier.modifierRecherche('Jean');
    notifier.modifierCategorie('Vêtements');
    notifier.modifierTri(TypeTri.prixDecroissant);

    notifier.reinitialiser();

    final etat = container.read(filtreFournisseur);

    expect(etat.recherche, '');
    expect(etat.categorie, isNull);
    expect(etat.tri, TypeTri.nom);

    final resultat = await lireProduitsFiltres();

    expect(resultat.length, 4);
  });
}