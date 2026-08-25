import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../fournisseurs/commande_fournisseur.dart';

class CommandesEcran extends ConsumerWidget {
  const CommandesEcran({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final commandes = ref.watch(commandeFournisseur);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes commandes'),
      ),
      body: commandes.isEmpty
          ? const _AucuneCommande()
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: commandes.length,
              separatorBuilder: (context, index) {
                return const SizedBox(height: 12);
              },
              itemBuilder: (context, index) {
                final commande = commandes[
                  commandes.length - 1 - index
                ];

                return Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(
                        Icons.shopping_bag_outlined,
                      ),
                    ),
                    title: Text(
                      commande.id,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '${commande.date.day.toString().padLeft(2, '0')}/'
                      '${commande.date.month.toString().padLeft(2, '0')}/'
                      '${commande.date.year}',
                    ),
                    trailing: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      crossAxisAlignment:
                          CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${commande.total.toStringAsFixed(2)} €',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${commande.articles.length} '
                          '${commande.articles.length > 1 ? 'articles' : 'article'}',
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class _AucuneCommande extends StatelessWidget {
  const _AucuneCommande();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 72,
            ),
            SizedBox(height: 16),
            Text(
              'Aucune commande',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Vos commandes apparaîtront ici '
              'après vos achats.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}