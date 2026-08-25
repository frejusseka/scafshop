import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:scafshop/fournisseurs/favoris_fournisseur.dart';
import 'package:scafshop/services/stockage_service.dart';

class FauxStockageService extends StockageService {
  Set<int> favorisSauvegardes = {};
  Set<int> favorisACharger = {};

  @override
  Future<Set<int>> chargerFavoris() async {
    return Set<int>.from(
      favorisACharger,
    );
  }

  @override
  Future<void> sauvegarderFavoris(
    Set<int> favoris,
  ) async {
    favorisSauvegardes = Set<int>.from(
      favoris,
    );
  }
}

void main() {
  late ProviderContainer container;
  late FauxStockageService stockage;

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

  test(
    'Les favoris sont vides au chargement '
    'si aucun favori n’est enregistré',
    () async {
      final favoris = await container
          .read(favorisFournisseur.future);

      expect(favoris, isEmpty);
    },
  );

  test(
    'Les favoris enregistrés sont chargés correctement',
    () async {
      stockage.favorisACharger = {1, 3};

      final favoris = await container
          .read(favorisFournisseur.future);

      expect(favoris, {1, 3});
    },
  );

  test(
    'Ajouter un produit aux favoris fonctionne',
    () async {
      final notifier = container.read(
        favorisFournisseur.notifier,
      );

      await notifier.basculerFavori(1);

      final favoris = await container
          .read(favorisFournisseur.future);

      expect(favoris, {1});
      expect(
        stockage.favorisSauvegardes,
        {1},
      );
    },
  );

  test(
    'Ajouter plusieurs produits aux favoris fonctionne',
    () async {
      final notifier = container.read(
        favorisFournisseur.notifier,
      );

      await notifier.basculerFavori(1);
      await notifier.basculerFavori(2);
      await notifier.basculerFavori(3);

      final favoris = await container
          .read(favorisFournisseur.future);

      expect(favoris, {1, 2, 3});
      expect(
        stockage.favorisSauvegardes,
        {1, 2, 3},
      );
    },
  );

  test(
    'Retirer un produit des favoris fonctionne',
    () async {
      stockage.favorisACharger = {1, 2};

      final notifier = container.read(
        favorisFournisseur.notifier,
      );

      await container.read(
        favorisFournisseur.future,
      );

      await notifier.basculerFavori(1);

      final favoris = await container
          .read(favorisFournisseur.future);

      expect(favoris, {2});
      expect(
        stockage.favorisSauvegardes,
        {2},
      );
    },
  );

  test(
    'estFavori retourne true pour un produit favori',
    () async {
      stockage.favorisACharger = {1, 3};

      final notifier = container.read(
        favorisFournisseur.notifier,
      );

      await container.read(
        favorisFournisseur.future,
      );

      expect(
        notifier.estFavori(1),
        isTrue,
      );

      expect(
        notifier.estFavori(3),
        isTrue,
      );
    },
  );

  test(
    'estFavori retourne false pour un produit non favori',
    () async {
      stockage.favorisACharger = {1, 3};

      final notifier = container.read(
        favorisFournisseur.notifier,
      );

      await container.read(
        favorisFournisseur.future,
      );

      expect(
        notifier.estFavori(2),
        isFalse,
      );

      expect(
        notifier.estFavori(4),
        isFalse,
      );
    },
  );

  test(
    'Retirer puis ajouter à nouveau un favori fonctionne',
    () async {
      stockage.favorisACharger = {1};

      final notifier = container.read(
        favorisFournisseur.notifier,
      );

      await container.read(
        favorisFournisseur.future,
      );

      await notifier.basculerFavori(1);

      var favoris = await container
          .read(favorisFournisseur.future);

      expect(favoris, isEmpty);

      await notifier.basculerFavori(1);

      favoris = await container
          .read(favorisFournisseur.future);

      expect(favoris, {1});
      expect(
        stockage.favorisSauvegardes,
        {1},
      );
    },
  );
}