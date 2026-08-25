import 'produit.dart';

class ArticlePanier {
  final Produit produit;
  final int quantite;

  const ArticlePanier({
    required this.produit,
    required this.quantite,
  });

  ArticlePanier copierAvec({
    int? quantite,
  }) {
    return ArticlePanier(
      produit: produit,
      quantite: quantite ?? this.quantite,
    );
  }

  double get sousTotal {
    return produit.prix * quantite;
  }

  Map<String, dynamic> toJson() {
    return {
      'produit': produit.toJson(),
      'quantite': quantite,
    };
  }

  factory ArticlePanier.fromJson(
    Map<String, dynamic> json,
  ) {
    return ArticlePanier(
      produit: Produit.fromJson(
        Map<String, dynamic>.from(
          json['produit'] as Map,
        ),
      ),
      quantite: json['quantite'] as int,
    );
  }
}