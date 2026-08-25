import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:scafshop/fournisseurs/commande_fournisseur.dart';
import 'package:scafshop/modeles/commande.dart';

void main() {
  late ProviderContainer container;

  final article = ArticleCommande(
    produitId: 1,
    nomProduit: 'T-shirt',
    prixUnitaire: 20.0,
    quantite: 2,
  );

  final commande = Commande(
    id: 'CMD-001',
    date: DateTime(2026, 8, 23),
    articles: [article],
    total: 40.0,
  );

  final autreCommande = Commande(
    id: 'CMD-002',
    date: DateTime(2026, 8, 24),
    articles: [article],
    total: 40.0,
  );

  setUp(() {
    container = ProviderContainer();
  });

  tearDown(() {
    container.dispose();
  });

  test('Les commandes sont vides au chargement', () {
    final commandes = container.read(
      commandeFournisseur,
    );

    expect(commandes, isEmpty);
  });

  test('Ajouter une commande fonctionne', () {
    container
        .read(commandeFournisseur.notifier)
        .ajouterCommande(commande);

    final commandes = container.read(
      commandeFournisseur,
    );

    expect(commandes.length, 1);
    expect(commandes.first.id, 'CMD-001');
    expect(commandes.first.total, 40.0);
  });

  test('Ajouter plusieurs commandes fonctionne', () {
    final notifier = container.read(
      commandeFournisseur.notifier,
    );

    notifier.ajouterCommande(commande);
    notifier.ajouterCommande(autreCommande);

    final commandes = container.read(
      commandeFournisseur,
    );

    expect(commandes.length, 2);
    expect(commandes[0].id, 'CMD-001');
    expect(commandes[1].id, 'CMD-002');
  });

  test('Supprimer une commande fonctionne', () {
    final notifier = container.read(
      commandeFournisseur.notifier,
    );

    notifier.ajouterCommande(commande);
    notifier.ajouterCommande(autreCommande);

    notifier.supprimerCommande('CMD-001');

    final commandes = container.read(
      commandeFournisseur,
    );

    expect(commandes.length, 1);
    expect(commandes.first.id, 'CMD-002');
  });

  test('Supprimer une commande inexistante ne modifie rien', () {
    final notifier = container.read(
      commandeFournisseur.notifier,
    );

    notifier.ajouterCommande(commande);

    notifier.supprimerCommande('CMD-999');

    final commandes = container.read(
      commandeFournisseur,
    );

    expect(commandes.length, 1);
    expect(commandes.first.id, 'CMD-001');
  });

  test('Vider les commandes fonctionne', () {
    final notifier = container.read(
      commandeFournisseur.notifier,
    );

    notifier.ajouterCommande(commande);
    notifier.ajouterCommande(autreCommande);

    notifier.viderCommandes();

    final commandes = container.read(
      commandeFournisseur,
    );

    expect(commandes, isEmpty);
  });

  test('Le sous-total d’un article est correct', () {
    expect(article.sousTotal, 40.0);
  });
}