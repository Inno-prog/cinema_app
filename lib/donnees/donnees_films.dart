import '../modeles/film.dart';

/// Source de données statique — toutes les données sont centralisées ici
/// et jamais codées en dur dans les widgets
class DonneesFilms {
  DonneesFilms._(); // constructeur privé, classe utilitaire

  static const List<Film> films = [
    Film(
      id: '1',
      titre: 'Inception',
      realisateur: 'Christopher Nolan',
      synopsis:
          'Un voleur qui s\'infiltre dans les rêves des gens pour leur dérober des secrets se voit offrir une chance de retrouver sa vie passée en échange d\'une mission impossible : implanter une idée dans l\'esprit d\'un PDG.',
      imageUrl: 'https://image.tmdb.org/t/p/w500/9gk7adHYeDvHkCSEqAvQNLV5Uge.jpg',
      note: 4.5,
      annee: 2010,
      genres: ['Science-fiction', 'Thriller', 'Action'],
      dureeMinutes: 148,
    ),
    Film(
      id: '2',
      titre: 'Interstellar',
      realisateur: 'Christopher Nolan',
      synopsis:
          'Dans un futur proche, la Terre est ravagée par des tempêtes de poussière. Un groupe d\'astronautes voyage à travers un trou de ver pour trouver une nouvelle planète habitable.',
      imageUrl: 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
      note: 4.7,
      annee: 2014,
      genres: ['Science-fiction', 'Drame', 'Aventure'],
      dureeMinutes: 169,
    ),
    Film(
      id: '3',
      titre: 'Le Parrain',
      realisateur: 'Francis Ford Coppola',
      synopsis:
          'Le patriarche vieillissant d\'une dynastie du crime organisé transfère le contrôle de son empire clandestin à son fils réticent.',
      imageUrl: 'https://image.tmdb.org/t/p/w500/3bhkrj58Vtu7enYsLeMMovrI8Ks.jpg',
      note: 4.9,
      annee: 1972,
      genres: ['Crime', 'Drame'],
      dureeMinutes: 175,
    ),
    Film(
      id: '4',
      titre: 'Parasite',
      realisateur: 'Bong Joon-ho',
      synopsis:
          'Une famille pauvre s\'infiltre progressivement dans la vie d\'une famille riche, jusqu\'à ce qu\'un événement inattendu bouleverse tout.',
      imageUrl: 'https://image.tmdb.org/t/p/w500/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg',
      note: 4.6,
      annee: 2019,
      genres: ['Thriller', 'Drame', 'Comédie'],
      dureeMinutes: 132,
    ),
    Film(
      id: '5',
      titre: 'The Dark Knight',
      realisateur: 'Christopher Nolan',
      synopsis:
          'Batman affronte le Joker, un criminel anarchiste qui sème le chaos à Gotham City et pousse le héros masqué dans ses derniers retranchements.',
      imageUrl: 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
      note: 4.8,
      annee: 2008,
      genres: ['Action', 'Crime', 'Drame'],
      dureeMinutes: 152,
    ),
    Film(
      id: '6',
      titre: 'Spirited Away',
      realisateur: 'Hayao Miyazaki',
      synopsis:
          'Une fillette de 10 ans se retrouve piégée dans un monde fantastique peuplé de dieux et de monstres, et doit travailler pour libérer ses parents transformés en cochons.',
      imageUrl: 'https://image.tmdb.org/t/p/w500/39wmItIWsg5sZMyRUHLkWBcuVCM.jpg',
      note: 4.7,
      annee: 2001,
      genres: ['Animation', 'Aventure', 'Fantastique'],
      dureeMinutes: 125,
    ),
    Film(
      id: '7',
      titre: 'Pulp Fiction',
      realisateur: 'Quentin Tarantino',
      synopsis:
          'Les histoires entrelacées de criminels, de gangsters, d\'un boxeur et d\'un couple de braqueurs à Los Angeles.',
      imageUrl: 'https://image.tmdb.org/t/p/w500/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg',
      note: 4.6,
      annee: 1994,
      genres: ['Crime', 'Thriller'],
      dureeMinutes: 154,
    ),
    Film(
      id: '8',
      titre: 'Amélie Poulain',
      realisateur: 'Jean-Pierre Jeunet',
      synopsis:
          'Une jeune serveuse parisienne timide décide d\'améliorer la vie des gens autour d\'elle tout en négligeant sa propre vie amoureuse.',
      imageUrl: 'https://image.tmdb.org/t/p/w500/f0uorE7K0sZnsTEoWMFZfGEDzLQ.jpg',
      note: 4.5,
      annee: 2001,
      genres: ['Romance', 'Comédie', 'Drame'],
      dureeMinutes: 122,
    ),
  ];

  /// Tous les genres disponibles extraits de la liste des films
  static List<String> get tousLesGenres {
    final genres = <String>{};
    for (final film in films) {
      genres.addAll(film.genres);
    }
    return ['Tous', ...genres.toList()..sort()];
  }
}
