import 'package:flutter/material.dart';
import '../modeles/film.dart';
import '../modeles/avis.dart';
import '../donnees/donnees_films.dart';

/// Fournisseur d'état global de l'application (Provider)
/// Gère : thème clair/sombre, favoris, filtres de recherche
class FournisseurApp extends ChangeNotifier {
  // --- Thème ---
  bool _modeNuit = false;
  bool get modeNuit => _modeNuit;

  void basculerTheme() {
    _modeNuit = !_modeNuit;
    notifyListeners();
  }

  // --- Liste des films avec favoris ---
  List<Film> _films = List.from(DonneesFilms.films);
  List<Film> get films => _films;

  /// Bascule le statut favori d'un film par son id
  void basculerFavori(String id) {
    _films = _films.map((f) {
      return f.id == id ? f.copyWith(estFavori: !f.estFavori) : f;
    }).toList();
    notifyListeners();
  }

  List<Film> get favoris => _films.where((f) => f.estFavori).toList();

  // --- Recherche et filtrage ---
  String _recherche = '';
  String _genreSelectionne = 'Tous';

  String get recherche => _recherche;
  String get genreSelectionne => _genreSelectionne;

  void mettreAJourRecherche(String valeur) {
    _recherche = valeur;
    notifyListeners();
  }

  void mettreAJourGenre(String genre) {
    _genreSelectionne = genre;
    notifyListeners();
  }

  /// Retourne la liste filtrée selon la recherche et le genre sélectionné
  List<Film> get filmsFiltres {
    return _films.where((film) {
      final correspondRecherche =
          film.titre.toLowerCase().contains(_recherche.toLowerCase()) ||
              film.realisateur.toLowerCase().contains(_recherche.toLowerCase());
      final correspondGenre =
          _genreSelectionne == 'Tous' || film.genres.contains(_genreSelectionne);
      return correspondRecherche && correspondGenre;
    }).toList();
  }

  /// Retourne un film par son id
  Film? obtenirFilmParId(String id) {
    try {
      return _films.firstWhere((f) => f.id == id);
    } catch (_) {
      return null;
    }
  }

  // --- Avis soumis par l'utilisateur ---
  final Map<String, List<Avis>> _avisParFilm = {};

  List<Avis> avisDeFilm(String filmId) => _avisParFilm[filmId] ?? [];

  void ajouterAvis(String filmId, Avis avis) {
    _avisParFilm[filmId] = [...avisDeFilm(filmId), avis];
    notifyListeners();
  }
}
