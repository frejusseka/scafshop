import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../fournisseurs/profil_fournisseur.dart';
import '../fournisseurs/theme_fournisseur.dart';

class ProfilEcran extends ConsumerWidget {
  const ProfilEcran({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final utilisateur = ref.watch(profilFournisseur);
    final themeAsync = ref.watch(themeFournisseur);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon profil'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const CircleAvatar(
            radius: 50,
            child: Icon(
              Icons.person,
              size: 50,
            ),
          ),

          const SizedBox(height: 24),

          Center(
            child: Text(
              utilisateur.nom,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall,
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 32),

          // Informations personnelles
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.email_outlined,
              ),
              title: const Text('Adresse e-mail'),
              subtitle: Text(utilisateur.email),
            ),
          ),

          const SizedBox(height: 12),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.phone_outlined,
              ),
              title: const Text('Téléphone'),
              subtitle: Text(utilisateur.telephone),
            ),
          ),

          const SizedBox(height: 24),

          // Thème de l'application
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.brightness_6_outlined,
              ),
              title: const Text('Thème'),
              subtitle: const Text(
                'Choisir l’apparence de l’application',
              ),
              trailing: themeAsync.when(
                loading: () => const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                ),
                error: (_, _) => const Icon(
                  Icons.error_outline,
                ),
                data: (themeMode) {
                  return DropdownButton<ThemeMode>(
                    value: themeMode,
                    underline: const SizedBox(),
                    items: const [
                      DropdownMenuItem(
                        value: ThemeMode.system,
                        child: Text('Système'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.light,
                        child: Text('Clair'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.dark,
                        child: Text('Sombre'),
                      ),
                    ],
                    onChanged: (ThemeMode? nouveauTheme) {
                      if (nouveauTheme == null) {
                        return;
                      }

                      ref
                          .read(themeFournisseur.notifier)
                          .definirTheme(nouveauTheme);
                    },
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Commandes
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.shopping_bag_outlined,
              ),
              title: const Text('Mes commandes'),
              subtitle: const Text(
                'Voir l’historique de mes commandes',
              ),
              onTap: () {
                context.push('/commandes');
              },
            ),
          ),

          const SizedBox(height: 12),

          // À propos
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.info_outline,
              ),
              title: const Text(
                'À propos de Scafshop',
              ),
              subtitle: const Text(
                'Application e-commerce Flutter',
              ),
            ),
          ),
        ],
      ),
    );
  }
}