/// Modèle représentant un avis utilisateur sur un film
class Avis {
  final String id;
  final String nom;
  final String email;
  final String commentaire;
  final double note;
  final DateTime date;

  Avis({
    required this.id,
    required this.nom,
    required this.email,
    required this.commentaire,
    required this.note,
    required this.date,
  });
}
