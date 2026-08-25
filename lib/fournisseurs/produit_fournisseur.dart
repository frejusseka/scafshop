import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../depots/produit_depot.dart';
import '../modeles/produit.dart';

final produitDepotFournisseur = Provider<ProduitDepot>((ref) {
  return ProduitDepot();
});

final produitsFournisseur = FutureProvider<List<Produit>>((ref) async {
  final depot = ref.watch(produitDepotFournisseur);

  return depot.chargerProduits();
});