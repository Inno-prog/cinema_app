import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

/// Widget réutilisable — affichage de la note avec étoiles
/// Peut être en lecture seule ou interactif (pour le formulaire d'avis)
class IndicateurNote extends StatelessWidget {
  final double note;
  final double taille;
  final bool interactif;
  final ValueChanged<double>? onNoteChangee;

  const IndicateurNote({
    super.key,
    required this.note,
    this.taille = 20,
    this.interactif = false,
    this.onNoteChangee,
  });

  @override
  Widget build(BuildContext context) {
    final couleurEtoile = Theme.of(context).colorScheme.secondary;

    if (interactif) {
      // Mode interactif pour le formulaire d'avis
      return RatingBar.builder(
        initialRating: note,
        minRating: 0.5,
        allowHalfRating: true,
        itemSize: taille,
        itemBuilder: (_, __) => Icon(Icons.star, color: couleurEtoile),
        onRatingUpdate: onNoteChangee ?? (_) {},
      );
    }

    // Mode lecture seule
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        RatingBarIndicator(
          rating: note,
          itemSize: taille,
          itemBuilder: (_, __) => Icon(Icons.star, color: couleurEtoile),
        ),
        const SizedBox(width: 6),
        Text(
          note.toStringAsFixed(1),
          style: TextStyle(
            fontSize: taille * 0.7,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
