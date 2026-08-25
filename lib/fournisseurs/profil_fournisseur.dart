import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../modeles/utilisateur.dart';

class ProfilFournisseur extends Notifier<Utilisateur> {
  @override
  Utilisateur build() {
    return const Utilisateur(
      nom: 'Utilisateur Scafshop',
      email: 'utilisateur@scafshop.com',
      telephone: '+225 00 00 00 00 00',
    );
  }

  void modifierProfil({
    String? nom,
    String? email,
    String? telephone,
  }) {
    state = Utilisateur(
      nom: nom ?? state.nom,
      email: email ?? state.email,
      telephone: telephone ?? state.telephone,
    );
  }
}

final profilFournisseur =
    NotifierProvider<ProfilFournisseur, Utilisateur>(
  ProfilFournisseur.new,
);