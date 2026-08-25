class Produit {
  final int id;
  final String nom;
  final String description;
  final double prix;
  final String categorie;
  final String image;

  const Produit({
    required this.id,
    required this.nom,
    required this.description,
    required this.prix,
    required this.categorie,
    required this.image,
  });

  factory Produit.fromJson(Map<String, dynamic> json) {
    return Produit(
      id: json['id'] as int,
      nom: json['nom'] as String,
      description: json['description'] as String,
      prix: (json['prix'] as num).toDouble(),
      categorie: json['categorie'] as String,
      image: json['image'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'description': description,
      'prix': prix,
      'categorie': categorie,
      'image': image,
    };
  }
}