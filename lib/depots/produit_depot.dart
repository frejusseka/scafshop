import 'dart:convert';

import 'package:flutter/services.dart';

import '../modeles/produit.dart';

class ProduitDepot {
  Future<List<Produit>> chargerProduits() async {
    final contenu = await rootBundle.loadString(
      'assets/donnees/produits.json',
    );

    final List<dynamic> donnees = jsonDecode(contenu);

    return donnees
        .map(
          (donnee) => Produit.fromJson(
            donnee as Map<String, dynamic>,
          ),
        )
        .toList();
  }
}