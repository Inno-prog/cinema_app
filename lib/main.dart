import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'donnees/donnees_films.dart';
import 'donnees/fournisseur_app.dart';
import 'ecrans/ecran_accueil.dart';
import 'ecrans/ecran_detail_film.dart';
import 'ecrans/ecran_favoris.dart';
import 'ecrans/ecran_formulaire_avis.dart';
import 'ecrans/ecran_parametres.dart';
import 'theme/theme_app.dart';

/// Point d'entrée principal de l'application
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FournisseurApp()),
      ],
      child: const CinemaApp(),
    ),
  );
}

/// Widget racine de l'application
class CinemaApp extends StatelessWidget {
  const CinemaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final fournisseur = context.watch<FournisseurApp>();
    final modeSombre = fournisseur.modeNuit;

    return MaterialApp.router(
      title: 'Cinéma App',
      debugShowCheckedModeBanner: false,
      theme: ThemeApp.clair,
      darkTheme: ThemeApp.sombre,
      themeMode: modeSombre ? ThemeMode.dark : ThemeMode.light,
      routerConfig: _routeur,
    );
  }
}

/// Configuration du routeur avec GoRouter
final GoRouter _routeur = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'accueil',
      pageBuilder: (context, state) => const MaterialPage(child: EcranAccueil()),
    ),
    GoRoute(
      path: '/film/:id',
      name: 'detail',
      pageBuilder: (context, state) {
        final id = state.pathParameters['id']!;
        final film = DonneesFilms.films.firstWhere((f) => f.id == id);
        return MaterialPage(child: EcranDetailFilm(filmId: film.id));
      },
    ),
    GoRoute(
      path: '/favoris',
      name: 'favoris',
      pageBuilder: (context, state) =>
          const MaterialPage(child: EcranFavoris()),
    ),
    GoRoute(
      path: '/avis',
      name: 'avis',
      pageBuilder: (context, state) {
        final filmId = state.uri.queryParameters['filmId'];
        return MaterialPage(child: EcranFormulaireAvis(filmId: filmId));
      },
    ),
    GoRoute(
      path: '/parametres',
      name: 'parametres',
      pageBuilder: (context, state) =>
          const MaterialPage(child: EcranParametres()),
    ),
  ],
);
