import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../modeles/article_panier.dart';
import '../modeles/produit.dart';
import '../services/stockage_service.dart';

class PanierNotifier extends Notifier<List<ArticlePanier>> {
  @override
  List<ArticlePanier> build() {
    _chargerPanier();

    return [];
  }

  Future<void> _chargerPanier() async {
    final stockage = ref.read(
      stockageServiceFournisseur,
    );

    final panier = await stockage.chargerPanier();

    if (!ref.mounted) {
      return;
    }

    state = panier;
  }

  void ajouterProduit(Produit produit) {
    final index = state.indexWhere(
      (article) => article.produit.id == produit.id,
    );

    if (index == -1) {
      state = [
        ...state,
        ArticlePanier(
          produit: produit,
          quantite: 1,
        ),
      ];
    } else {
      final article = state[index];

      final articleModifie = article.copierAvec(
        quantite: article.quantite + 1,
      );

      state = [
        for (int i = 0; i < state.length; i++)
          if (i == index)
            articleModifie
          else
            state[i],
      ];
    }

    _sauvegarder();
  }

  void supprimerProduit(Produit produit) {
    state = state
        .where(
          (article) => article.produit.id != produit.id,
        )
        .toList();

    _sauvegarder();
  }

  void modifierQuantite(
    Produit produit,
    int quantite,
  ) {
    if (quantite <= 0) {
      supprimerProduit(produit);
      return;
    }

    state = [
      for (final article in state)
        if (article.produit.id == produit.id)
          article.copierAvec(
            quantite: quantite,
          )
        else
          article,
    ];

    _sauvegarder();
  }

  void viderPanier() {
    state = [];

    _sauvegarder();
  }

  Future<void> _sauvegarder() async {
    if (!ref.mounted) {
      return;
    }

    final stockage = ref.read(
      stockageServiceFournisseur,
    );

    await stockage.sauvegarderPanier(state);
  }
}

final panierFournisseur =
    NotifierProvider<PanierNotifier, List<ArticlePanier>>(
  PanierNotifier.new,
);

final nombreArticlesPanierFournisseur =
    Provider<int>((ref) {
  final articles = ref.watch(
    panierFournisseur,
  );

  return articles.fold(
    0,
    (total, article) => total + article.quantite,
  );
});

final totalPanierFournisseur =
    Provider<double>((ref) {
  final articles = ref.watch(
    panierFournisseur,
  );

  return articles.fold(
    0,
    (total, article) => total + article.sousTotal,
  );
});