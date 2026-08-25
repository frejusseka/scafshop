import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/stockage_service.dart';

class ThemeNotifier extends AsyncNotifier<ThemeMode> {
  @override
  Future<ThemeMode> build() async {
    final stockageService = ref.read(
      stockageServiceFournisseur,
    );

    final themeSauvegarde =
        await stockageService.chargerTheme();

    switch (themeSauvegarde) {
      case 'light':
        return ThemeMode.light;

      case 'dark':
        return ThemeMode.dark;

      case 'system':
        return ThemeMode.system;

      default:
        return ThemeMode.system;
    }
  }

  Future<void> definirTheme(
    ThemeMode themeMode,
  ) async {
    final stockageService = ref.read(
      stockageServiceFournisseur,
    );

    final valeur = switch (themeMode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };

    await stockageService.sauvegarderTheme(
      valeur,
    );

    state = AsyncData(themeMode);
  }

  Future<void> activerModeClair() async {
    await definirTheme(
      ThemeMode.light,
    );
  }

  Future<void> activerModeSombre() async {
    await definirTheme(
      ThemeMode.dark,
    );
  }

  Future<void> utiliserThemeSysteme() async {
    await definirTheme(
      ThemeMode.system,
    );
  }
}

final themeFournisseur =
    AsyncNotifierProvider<ThemeNotifier, ThemeMode>(
  ThemeNotifier.new,
);