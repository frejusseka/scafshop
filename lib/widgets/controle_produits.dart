import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../fournisseurs/filtre_fournisseur.dart';
import '../fournisseurs/produit_fournisseur.dart';

class ControleProduits extends ConsumerWidget {
  const ControleProduits({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filtre = ref.watch(filtreFournisseur);
    final produitsAsync = ref.watch(produitsFournisseur);

    final categories = produitsAsync.maybeWhen(
      data: (produits) {
        return produits
            .map((produit) => produit.categorie)
            .toSet()
            .toList()
          ..sort();
      },
      orElse: () => <String>[],
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        8,
        16,
        8,
      ),
      child: Column(
        children: [
          TextField(
            onChanged: (valeur) {
              ref
                  .read(filtreFournisseur.notifier)
                  .modifierRecherche(valeur);
            },
            decoration: InputDecoration(
              hintText: 'Rechercher un produit...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: filtre.recherche.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        ref
                            .read(filtreFournisseur.notifier)
                            .modifierRecherche('');
                      },
                      icon: const Icon(Icons.clear),
                      tooltip: 'Effacer la recherche',
                    )
                  : null,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String?>(
                  initialValue: filtre.categorie,
                  decoration: const InputDecoration(
                    labelText: 'Catégorie',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    const DropdownMenuItem<String?>(
                      value: null,
                      child: Text('Toutes'),
                    ),
                    ...categories.map(
                      (categorie) {
                        return DropdownMenuItem<String?>(
                          value: categorie,
                          child: Text(categorie),
                        );
                      },
                    ),
                  ],
                  onChanged: (categorie) {
                    ref
                        .read(filtreFournisseur.notifier)
                        .modifierCategorie(categorie);
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<TypeTri>(
                  initialValue: filtre.tri,
                  decoration: const InputDecoration(
                    labelText: 'Trier par',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: TypeTri.nom,
                      child: Text('Nom'),
                    ),
                    DropdownMenuItem(
                      value: TypeTri.prixCroissant,
                      child: Text('Prix croissant'),
                    ),
                    DropdownMenuItem(
                      value: TypeTri.prixDecroissant,
                      child: Text('Prix décroissant'),
                    ),
                  ],
                  onChanged: (tri) {
                    if (tri == null) {
                      return;
                    }

                    ref
                        .read(filtreFournisseur.notifier)
                        .modifierTri(tri);
                  },
                ),
              ),
            ],
          ),
          if (filtre.recherche.isNotEmpty ||
              filtre.categorie != null ||
              filtre.tri != TypeTri.nom)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  ref
                      .read(filtreFournisseur.notifier)
                      .reinitialiser();
                },
                icon: const Icon(Icons.restart_alt),
                label: const Text('Réinitialiser'),
              ),
            ),
        ],
      ),
    );
  }
}