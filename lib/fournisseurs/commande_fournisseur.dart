import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../modeles/commande.dart';

class CommandeNotifier extends Notifier<List<Commande>> {
  @override
  List<Commande> build() {
    return [];
  }

  void ajouterCommande(Commande commande) {
    state = [
      ...state,
      commande,
    ];
  }

  void supprimerCommande(String id) {
    state = state
        .where(
          (commande) => commande.id != id,
        )
        .toList();
  }

  void viderCommandes() {
    state = [];
  }
}

final commandeFournisseur =
    NotifierProvider<CommandeNotifier, List<Commande>>(
  CommandeNotifier.new,
);