import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../modeles/produit.dart';
import 'produit_fournisseur.dart';

enum TypeTri {
  nom,
  prixCroissant,
  prixDecroissant,
}

class FiltreEtat {
  final String recherche;
  final String? categorie;
  final TypeTri tri;

  const FiltreEtat({
    this.recherche = '',
    this.categorie,
    this.tri = TypeTri.nom,
  });

  FiltreEtat copyWith({
    String? recherche,
    String? categorie,
    TypeTri? tri,
    bool supprimerCategorie = false,
  }) {
    return FiltreEtat(
      recherche: recherche ?? this.recherche,
      categorie: supprimerCategorie
          ? null
          : categorie ?? this.categorie,
      tri: tri ?? this.tri,
    );
  }
}

class FiltreFournisseur extends Notifier<FiltreEtat> {
  @override
  FiltreEtat build() {
    return const FiltreEtat();
  }

  void modifierRecherche(String recherche) {
    state = state.copyWith(
      recherche: recherche,
    );
  }

  void modifierCategorie(String? categorie) {
    if (categorie == null) {
      state = state.copyWith(
        supprimerCategorie: true,
      );
      return;
    }

    state = state.copyWith(
      categorie: categorie,
    );
  }

  void modifierTri(TypeTri tri) {
    state = state.copyWith(
      tri: tri,
    );
  }

  void reinitialiser() {
    state = const FiltreEtat();
  }
}

final filtreFournisseur =
    NotifierProvider<FiltreFournisseur, FiltreEtat>(
  FiltreFournisseur.new,
);

final produitsFiltresFournisseur =
    Provider<AsyncValue<List<Produit>>>((ref) {
  final produitsAsync = ref.watch(produitsFournisseur);
  final filtre = ref.watch(filtreFournisseur);

  return produitsAsync.when(
    loading: () {
      return const AsyncValue.loading();
    },
    error: (erreur, trace) {
      return AsyncValue.error(
        erreur,
        trace,
      );
    },
    data: (produits) {
      var resultat = produits.where((produit) {
        final recherche = filtre.recherche
            .trim()
            .toLowerCase();

        final correspondRecherche =
            recherche.isEmpty ||
            produit.nom.toLowerCase().contains(recherche) ||
            produit.description
                .toLowerCase()
                .contains(recherche) ||
            produit.categorie
                .toLowerCase()
                .contains(recherche);

        final correspondCategorie =
            filtre.categorie == null ||
            produit.categorie == filtre.categorie;

        return correspondRecherche &&
            correspondCategorie;
      }).toList();

      switch (filtre.tri) {
        case TypeTri.nom:
          resultat.sort(
            (a, b) => a.nom.compareTo(b.nom),
          );
          break;

        case TypeTri.prixCroissant:
          resultat.sort(
            (a, b) => a.prix.compareTo(b.prix),
          );
          break;

        case TypeTri.prixDecroissant:
          resultat.sort(
            (a, b) => b.prix.compareTo(a.prix),
          );
          break;
      }

      return AsyncValue.data(resultat);
    },
  );
});