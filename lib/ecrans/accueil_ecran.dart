import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../fournisseurs/filtre_fournisseur.dart';
import '../widgets/carte_produit.dart';
import '../widgets/controle_produits.dart';

class AccueilEcran extends ConsumerWidget {
  const AccueilEcran({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final produitsAsync = ref.watch(
      produitsFiltresFournisseur,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scafshop'),
      ),
      body: Column(
        children: [
          const ControleProduits(),
          Expanded(
            child: produitsAsync.when(
              loading: () {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
              error: (erreur, trace) {
                return Center(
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
                );
              },
              data: (produits) {
                if (produits.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Aucun produit ne correspond '
                        'à votre recherche.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                return LayoutBuilder(
                  builder: (context, contraintes) {
                    final largeur = contraintes.maxWidth;

                    final nombreColonnes = largeur < 600
                        ? 2
                        : largeur < 900
                            ? 3
                            : largeur < 1200
                                ? 4
                                : 5;

                    return GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: nombreColonnes,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.72,
                      ),
                      itemCount: produits.length,
                      itemBuilder: (context, index) {
                        final produit = produits[index];

                        return CarteProduit(
                          produit: produit,
                          onTap: () {
                            context.push(
                              '/detail',
                              extra: produit,
                            );
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
