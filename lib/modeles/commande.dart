class Commande {
  final String id;
  final DateTime date;
  final List<ArticleCommande> articles;
  final double total;

  const Commande({
    required this.id,
    required this.date,
    required this.articles,
    required this.total,
  });
}

class ArticleCommande {
  final int produitId;
  final String nomProduit;
  final double prixUnitaire;
  final int quantite;

  const ArticleCommande({
    required this.produitId,
    required this.nomProduit,
    required this.prixUnitaire,
    required this.quantite,
  });

  double get sousTotal => prixUnitaire * quantite;
}