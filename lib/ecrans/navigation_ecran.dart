import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../fournisseurs/favoris_fournisseur.dart';
import '../fournisseurs/panier_fournisseur.dart';
import 'accueil_ecran.dart';
import 'favoris_ecran.dart';
import 'panier_ecran.dart';
import 'profil_ecran.dart';

class NavigationEcran extends ConsumerStatefulWidget {
  const NavigationEcran({
    super.key,
  });

  @override
  ConsumerState<NavigationEcran> createState() {
    return _NavigationEcranState();
  }
}

class _NavigationEcranState
    extends ConsumerState<NavigationEcran> {
  int _indexSelectionne = 0;

  static const List<Widget> _ecrans = [
    AccueilEcran(),
    FavorisEcran(),
    PanierEcran(),
    ProfilEcran(),
  ];

  void _changerOnglet(int index) {
    setState(() {
      _indexSelectionne = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final nombreArticlesPanier = ref.watch(
      nombreArticlesPanierFournisseur,
    );

    final favorisAsync = ref.watch(
      favorisFournisseur,
    );

    final nombreFavoris = favorisAsync.when(
      loading: () => 0,
      error: (_, _) => 0,
      data: (favoris) => favoris.length,
    );

    return Scaffold(
      body: IndexedStack(
        index: _indexSelectionne,
        children: _ecrans,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indexSelectionne,
        onDestinationSelected: _changerOnglet,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Accueil',
          ),

          NavigationDestination(
            icon: _iconeAvecBadge(
              icon: Icons.favorite_border,
              nombre: nombreFavoris,
            ),
            selectedIcon: _iconeAvecBadge(
              icon: Icons.favorite,
              nombre: nombreFavoris,
            ),
            label: 'Favoris',
          ),

          NavigationDestination(
            icon: _iconeAvecBadge(
              icon: Icons.shopping_cart_outlined,
              nombre: nombreArticlesPanier,
            ),
            selectedIcon: _iconeAvecBadge(
              icon: Icons.shopping_cart,
              nombre: nombreArticlesPanier,
            ),
            label: 'Panier',
          ),

          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget _iconeAvecBadge({
    required IconData icon,
    required int nombre,
  }) {
    if (nombre == 0) {
      return Icon(icon);
    }

    return Badge(
      label: Text(nombre.toString()),
      child: Icon(icon),
    );
  }
}