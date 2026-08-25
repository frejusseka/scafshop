import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../fournisseurs/favoris_fournisseur.dart';
import '../fournisseurs/produit_fournisseur.dart';
import '../widgets/carte_produit.dart';

class FavorisEcran extends ConsumerWidget {
  const FavorisEcran({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorisEtat = ref.watch(favorisFournisseur);
    final produitsEtat = ref.watch(produitsFournisseur);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes favoris'),
      ),
      body: favorisEtat.when(
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (erreur, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 48,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Impossible de charger les favoris.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  erreur.toString(),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () {
                    ref.invalidate(favorisFournisseur);
                  },
                  child: const Text('Réessayer'),
                ),
              ],
            ),
          ),
        ),
        data: (favoris) {
          if (favoris.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 64,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Aucun favori pour le moment.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Ajoutez des produits à vos favoris '
                      'pour les retrouver ici.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }

          return produitsEtat.when(
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
            error: (erreur, _) => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Impossible de charger les produits.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      erreur.toString(),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            data: (produits) {
              final produitsFavoris = produits
                  .where(
                    (produit) => favoris.contains(produit.id),
                  )
                  .toList();

              if (produitsFavoris.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Les produits favoris ne sont plus '
                      'disponibles.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              }

              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate:
                    const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 300,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: produitsFavoris.length,
                itemBuilder: (context, index) {
                  final produit = produitsFavoris[index];

                  return CarteProduit(
                    produit: produit,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}