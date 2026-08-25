import 'package:go_router/go_router.dart';

import '../ecrans/navigation_ecran.dart';
import '../ecrans/commandes_ecran.dart';
import '../ecrans/detail_produit_ecran.dart';
import '../modeles/produit.dart';

final GoRouter routeur = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) {
        return const NavigationEcran();
      },
    ),

    GoRoute(
      path: '/detail',
      builder: (context, state) {
        final produit = state.extra as Produit;

        return DetailProduitEcran(
          produit: produit,
        );
      },
    ),

    GoRoute(
      path: '/commandes',
      builder: (context, state) {
        return const CommandesEcran();
      },
    ),
  ],
);
