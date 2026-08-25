import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:scafshop/ecrans/accueil_ecran.dart';
import 'package:scafshop/fournisseurs/filtre_fournisseur.dart';
import 'package:scafshop/fournisseurs/produit_fournisseur.dart';
import 'package:scafshop/modeles/produit.dart';
import 'package:scafshop/widgets/carte_produit.dart';

void main() {
  testWidgets(
    'AccueilEcran affiche le titre Scafshop',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            produitsFiltresFournisseur.overrideWithValue(
              const AsyncData([]),
            ),
          ],
          child: const MaterialApp(
            home: AccueilEcran(),
          ),
        ),
      );

      await tester.pump();

      expect(
        find.text('Scafshop'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'AccueilEcran affiche le champ de recherche',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            produitsFiltresFournisseur.overrideWithValue(
              const AsyncData([]),
            ),
          ],
          child: const MaterialApp(
            home: AccueilEcran(),
          ),
        ),
      );

      await tester.pump();

      expect(
        find.byType(TextField),
        findsOneWidget,
      );

      expect(
        find.text('Rechercher un produit...'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'AccueilEcran affiche les produits disponibles',
    (tester) async {
      final produit1 = Produit(
        id: 1,
        nom: 'T-shirt',
        description: 'T-shirt en coton',
        prix: 20.0,
        categorie: 'Vêtements',
        image: 'assets/images/tshirt.jpg',
      );

      final produit2 = Produit(
        id: 2,
        nom: 'Jean',
        description: 'Jean classique',
        prix: 40.0,
        categorie: 'Vêtements',
        image: 'assets/images/jean.jpg',
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            produitsFiltresFournisseur.overrideWithValue(
              AsyncData([
                produit1,
                produit2,
              ]),
            ),
          ],
          child: const MaterialApp(
            home: AccueilEcran(),
          ),
        ),
      );

      await tester.pump();

      expect(
        find.text('T-shirt'),
        findsOneWidget,
      );

      expect(
        find.text('Jean'),
        findsOneWidget,
      );

      expect(
        find.byType(CarteProduit),
        findsNWidgets(2),
      );
    },
  );

  testWidgets(
    'La recherche filtre les produits affichés',
    (tester) async {
      final produit1 = Produit(
        id: 1,
        nom: 'T-shirt',
        description: 'T-shirt en coton',
        prix: 20.0,
        categorie: 'Vêtements',
        image: 'assets/images/tshirt.jpg',
      );

      final produit2 = Produit(
        id: 2,
        nom: 'Jean',
        description: 'Jean classique',
        prix: 40.0,
        categorie: 'Vêtements',
        image: 'assets/images/jean.jpg',
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            produitsFournisseur.overrideWithValue(
              AsyncData([
                produit1,
                produit2,
              ]),
            ),
          ],
          child: const MaterialApp(
            home: AccueilEcran(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Les deux produits sont affichés au départ.
      expect(
        find.byType(CarteProduit),
        findsNWidgets(2),
      );

      final champRecherche = find.byType(TextField);

      await tester.enterText(
        champRecherche,
        'Jean',
      );

      await tester.pumpAndSettle();

      // Le champ de recherche contient bien "Jean".
      expect(
        find.text('Jean'),
        findsAtLeastNWidgets(1),
      );

      // Un seul produit doit maintenant être affiché.
      expect(
        find.byType(CarteProduit),
        findsOneWidget,
      );

      // Le produit Jean est affiché.
      expect(
        find.descendant(
          of: find.byType(CarteProduit),
          matching: find.text('Jean'),
        ),
        findsOneWidget,
      );

      // Le produit T-shirt n'est plus affiché.
      expect(
        find.descendant(
          of: find.byType(CarteProduit),
          matching: find.text('T-shirt'),
        ),
        findsNothing,
      );
    },
  );
}