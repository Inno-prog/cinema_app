/// Modèle représentant un film dans l'application
class Film {
  final String id;
  final String titre;
  final String realisateur;
  final String synopsis;
  final String imageUrl;
  final double note; // note sur 5
  final int annee;
  final List<String> genres;
  final int dureeMinutes;
  final bool estFavori;

  const Film({
    required this.id,
    required this.titre,
    required this.realisateur,
    required this.synopsis,
    required this.imageUrl,
    required this.note,
    required this.annee,
    required this.genres,
    required this.dureeMinutes,
    this.estFavori = false,
  });

  /// Crée une copie du film avec les champs modifiés
  Film copyWith({bool? estFavori}) => Film(
        id: id,
        titre: titre,
        realisateur: realisateur,
        synopsis: synopsis,
        imageUrl: imageUrl,
        note: note,
        annee: annee,
        genres: genres,
        dureeMinutes: dureeMinutes,
        estFavori: estFavori ?? this.estFavori,
      );

  /// Durée formatée en heures et minutes
  String get dureeFormatee {
    final heures = dureeMinutes ~/ 60;
    final minutes = dureeMinutes % 60;
    return '${heures}h${minutes.toString().padLeft(2, '0')}';
  }
}
