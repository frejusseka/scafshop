import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../fournisseurs/favoris_fournisseur.dart';
import '../modeles/produit.dart';

class CarteProduit extends ConsumerWidget {
  final Produit produit;
  final VoidCallback? onTap;

  const CarteProduit({
    super.key,
    required this.produit,
    this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorisAsync = ref.watch(favorisFournisseur);

    final estFavori = favorisAsync.when(
      data: (favoris) => favoris.contains(produit.id),
      loading: () => false,
      error: (_, _) => false,
    );

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      produit.image,
                      fit: BoxFit.cover,
                      errorBuilder: (context, erreur, trace) {
                        return const Center(
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            size: 48,
                          ),
                        );
                      },
                    ),
                  ),

                  Positioned(
                    top: 8,
                    right: 8,
                    child: Material(
                      color: Theme.of(context)
                          .colorScheme
                          .surface
                          .withValues(alpha: 0.9),
                      shape: const CircleBorder(),
                      child: IconButton(
                        onPressed: () {
                          ref
                              .read(
                                favorisFournisseur.notifier,
                              )
                              .basculerFavori(produit.id);
                        },
                        tooltip: estFavori
                            ? 'Retirer des favoris'
                            : 'Ajouter aux favoris',
                        icon: Icon(
                          estFavori
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: estFavori
                              ? Colors.red
                              : Colors.grey,    
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    produit.nom,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    produit.categorie,
                    style: TextStyle(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurfaceVariant,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '${produit.prix.toStringAsFixed(2)} €',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}