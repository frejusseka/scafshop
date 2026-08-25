import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/stockage_service.dart';

class FavorisNotifier extends AsyncNotifier<Set<int>> {
  @override
  Future<Set<int>> build() async {
    final stockage = ref.read(
      stockageServiceFournisseur,
    );

    return stockage.chargerFavoris();
  }

  Future<void> basculerFavori(int produitId) async {
    // On attend que le chargement initial des favoris soit terminé.
    final favorisActuels = await future;

    final nouveauxFavoris = Set<int>.from(
      favorisActuels,
    );

    if (nouveauxFavoris.contains(produitId)) {
      nouveauxFavoris.remove(produitId);
    } else {
      nouveauxFavoris.add(produitId);
    }

    state = AsyncData(nouveauxFavoris);

    final stockage = ref.read(
      stockageServiceFournisseur,
    );

    await stockage.sauvegarderFavoris(
      nouveauxFavoris,
    );
  }

  bool estFavori(int produitId) {
    final favoris = state.value ?? <int>{};

    return favoris.contains(produitId);
  }
}

final favorisFournisseur =
    AsyncNotifierProvider<FavorisNotifier, Set<int>>(
  FavorisNotifier.new,
);