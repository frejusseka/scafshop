import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../fournisseurs/panier_fournisseur.dart';

class PanierEcran extends ConsumerWidget {
  const PanierEcran({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final articles = ref.watch(panierFournisseur);
    final total = ref.watch(totalPanierFournisseur);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon panier'),
        actions: [
          if (articles.isNotEmpty)
            IconButton(
              onPressed: () {
                _confirmerViderPanier(context, ref);
              },
              tooltip: 'Vider le panier',
              icon: const Icon(Icons.delete_sweep),
            ),
        ],
      ),
      body: articles.isEmpty
          ? const _PanierVide()
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: articles.length,
                    separatorBuilder: (context, index) {
                      return const SizedBox(height: 12);
                    },
                    itemBuilder: (context, index) {
                      final article = articles[index];

                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 80,
                                height: 80,
                                child: Image.asset(
                                  article.produit.image,
                                  fit: BoxFit.cover,
                                  errorBuilder:
                                      (context, erreur, trace) {
                                    return const Icon(
                                      Icons.image_not_supported_outlined,
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      article.produit.nom,
                                      maxLines: 2,
                                      overflow:
                                          TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight:
                                            FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      '${article.produit.prix.toStringAsFixed(2)} €',
                                    ),

                                    const SizedBox(height: 8),

                                    Row(
                                      children: [
                                        IconButton(
                                          onPressed: () {
                                            ref
                                                .read(
                                                  panierFournisseur
                                                      .notifier,
                                                )
                                                .modifierQuantite(
                                                  article.produit,
                                                  article.quantite - 1,
                                                );
                                          },
                                          icon: const Icon(
                                            Icons.remove,
                                          ),
                                        ),

                                        Text(
                                          '${article.quantite}',
                                          style:
                                              const TextStyle(
                                            fontWeight:
                                                FontWeight.bold,
                                          ),
                                        ),

                                        IconButton(
                                          onPressed: () {
                                            ref
                                                .read(
                                                  panierFournisseur
                                                      .notifier,
                                                )
                                                .modifierQuantite(
                                                  article.produit,
                                                  article.quantite + 1,
                                                );
                                          },
                                          icon: const Icon(
                                            Icons.add,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 8),

                              Text(
                                '${article.sousTotal.toStringAsFixed(2)} €',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${total.toStringAsFixed(2)} €',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  void _confirmerViderPanier(
    BuildContext context,
    WidgetRef ref,
  ) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Vider le panier ?'),
          content: const Text(
            'Tous les produits seront retirés du panier.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () {
                ref
                    .read(panierFournisseur.notifier)
                    .viderPanier();

                Navigator.of(context).pop();
              },
              child: const Text('Vider'),
            ),
          ],
        );
      },
    );
  }
}

class _PanierVide extends StatelessWidget {
  const _PanierVide();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 72,
          ),
          SizedBox(height: 16),
          Text(
            'Votre panier est vide.',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Ajoutez des produits pour commencer vos achats.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}