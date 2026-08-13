# 🎬 Cinéma App

Application Flutter multi-écrans dédiée à la consultation de films. Elle permet de naviguer entre plusieurs écrans, de rechercher et filtrer des films, de consulter leurs détails, de gérer ses favoris et de soumettre des avis.

## Fonctionnalités

- **4 écrans distincts** : Accueil, Détail film, Favoris, Avis, Paramètres
- **Navigation** avec GoRouter (routes nommées)
- **Recherche et filtrage** par titre/réalisateur et par genre
- **Écran de détail** avec passage de paramètre (id du film)
- **Formulaire** avec validation (nom, email, commentaire + note)
- **Thème clair / sombre** avec basculement dynamique
- **Responsive** : adapté mobile et tablette
- **8+ widgets différents** : ListView, GridView, Stack, Card, SliverAppBar, SliverToBoxAdapter, Chip, FilterChip, etc.
- **3 widgets réutilisables** : `carte_film.dart`, `barre_recherche.dart`, `indicateur_note.dart`
- **Séparation données/UI** : toutes les données sont dans `donnees/`

## Architecture

```
lib/
├── donnees/
│   ├── donnees_films.dart       # Données statiques des films
│   └── fournisseur_app.dart     # Provider (état global)
├── modeles/
│   ├── film.dart                # Modèle Film
│   └── avis.dart                # Modèle Avis
├── ecrans/
│   ├── ecran_accueil.dart       # Liste/grille + recherche + filtre
│   ├── ecran_detail_film.dart   # Détail d'un film
│   ├── ecran_favoris.dart       # Films favoris
│   ├── ecran_formulaire_avis.dart # Formulaire d'avis
│   └── ecran_parametres.dart    # Paramètres + thème
├── widgets/
│   ├── carte_film.dart          # Carte film (liste & grille)
│   ├── barre_recherche.dart     # Recherche + filtre genre
│   ├── indicateur_note.dart     # Étoiles de notation
│   └── barre_navigation.dart    # Barre de navigation basse
└── theme/
    └── theme_app.dart           # Thèmes clair & sombre
```

## Lancer le projet

```bash
# Installer les dépendances
flutter pub get

# Lancer sur mobile / émulateur / web
flutter run

# Lancer sur Chrome (web)
flutter run -d chrome
```

## Captures d'écran

> Captures à réaliser après lancement :

- **Accueil** (liste) — recherche et filtre par genre
- **Accueil** (grille) — vue tablette
- **Détail film** — SliverAppBar + Stack + infos
- **Favoris** — liste des films aimés
- **Formulaire avis** — validation des champs
- **Paramètres** — bascule thème clair/sombre
- **Thème sombre** — appli en mode nuit

## Points techniques

- **Navigation** : GoRouter avec routes nommées (`/`, `/film/:id`, `/favoris`, `/avis`, `/parametres`)
- **State management** : Provider (`FournisseurApp`)
- **Thème** : Material 3 avec `ColorScheme.fromSeed`
- **Responsive** : `MediaQuery` + colonnes adaptatives
- **Images** : `cached_network_image` pour le chargement asynchrone

## Auteur

Projet de certification Flutter — Multi-screen app with navigation.
