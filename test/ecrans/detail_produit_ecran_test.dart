import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:scafshop/ecrans/detail_produit_ecran.dart';
import 'package:scafshop/modeles/produit.dart';

void main() {
  testWidgets(
    'DetailProduitEcran affiche les informations du produit',
    (tester) async {
      final produit = Produit(
        id: 1,
        nom: 'T-shirt',
        description: 'T-shirt en coton',
        prix: 20.0,
        categorie: 'Vêtements',
        image: 'assets/images/tshirt.jpg',
      );

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: DetailProduitEcran(
              produit: produit,
            ),
          ),
        ),
      );

      await tester.pump();

      // Le nom apparaît deux fois :
      // une fois dans l'AppBar et une fois dans le contenu.
      expect(
        find.text('T-shirt'),
        findsNWidgets(2),
      );

      expect(
        find.text('Vêtements'),
        findsOneWidget,
      );

      expect(
        find.text('20.00 €'),
        findsOneWidget,
      );

      expect(
        find.text('Description'),
        findsOneWidget,
      );

      expect(
        find.text('T-shirt en coton'),
        findsOneWidget,
      );

      expect(
        find.text('Ajouter au panier'),
        findsOneWidget,
      );
    },
  );

}