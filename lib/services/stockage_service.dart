import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../modeles/article_panier.dart';

class StockageService {
  static const String _cleFavoris = 'favoris';
  static const String _cleTheme = 'theme';
  static const String _clePanier = 'panier';

  final SharedPreferencesAsync? _preferences;

  StockageService({
    SharedPreferencesAsync? preferences,
  }) : _preferences = preferences;

  factory StockageService.reel() {
    return StockageService(
      preferences: SharedPreferencesAsync(),
    );
  }

  SharedPreferencesAsync get _prefs {
    final preferences = _preferences;

    if (preferences == null) {
      throw StateError(
        'StockageService doit recevoir une instance '
        'de SharedPreferencesAsync pour utiliser le stockage réel.',
      );
    }

    return preferences;
  }

  // =========================
  // FAVORIS
  // =========================

  Future<Set<int>> chargerFavoris() async {
    final favoris = await _prefs.getStringList(
      _cleFavoris,
    );

    if (favoris == null || favoris.isEmpty) {
      return <int>{};
    }

    return favoris.map(int.parse).toSet();
  }

  Future<void> sauvegarderFavoris(
    Set<int> favoris,
  ) async {
    final ids = favoris
        .map((id) => id.toString())
        .toList();

    await _prefs.setStringList(
      _cleFavoris,
      ids,
    );
  }

  // =========================
  // THÈME
  // =========================

  Future<String?> chargerTheme() async {
    return _prefs.getString(_cleTheme);
  }

  Future<void> sauvegarderTheme(
    String theme,
  ) async {
    await _prefs.setString(
      _cleTheme,
      theme,
    );
  }

  // =========================
  // PANIER
  // =========================

  Future<List<ArticlePanier>> chargerPanier() async {
    final panierJson = await _prefs.getString(
      _clePanier,
    );

    if (panierJson == null || panierJson.isEmpty) {
      return <ArticlePanier>[];
    }

    final liste = jsonDecode(panierJson) as List;

    return liste
        .map(
          (article) => ArticlePanier.fromJson(
            Map<String, dynamic>.from(
              article as Map,
            ),
          ),
        )
        .toList();
  }

  Future<void> sauvegarderPanier(
    List<ArticlePanier> panier,
  ) async {
    final panierJson = jsonEncode(
      panier
          .map(
            (article) => article.toJson(),
          )
          .toList(),
    );

    await _prefs.setString(
      _clePanier,
      panierJson,
    );
  }
}

// =====================================================
// PROVIDER UNIQUE DU SERVICE DE STOCKAGE
// =====================================================

final stockageServiceFournisseur =
    Provider<StockageService>((ref) {
  return StockageService.reel();
});