import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../modeles/film.dart';

/// Widget réutilisable — carte d'affichage d'un film
/// Utilisé dans la liste et la grille de l'écran d'accueil
class CarteFilm extends StatelessWidget {
  final Film film;
  final VoidCallback onTap;
  final VoidCallback onFavoriTap;
  final bool afficherEnGrille;

  const CarteFilm({
    super.key,
    required this.film,
    required this.onTap,
    required this.onFavoriTap,
    this.afficherEnGrille = false,
  });

  @override
  Widget build(BuildContext context) {
    return afficherEnGrille ? _construireGrille(context) : _construireListe(context);
  }

  /// Affichage en mode liste (horizontal)
  Widget _construireListe(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Row(
          children: [
            // Affiche du film
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
              child: _imageFilm(width: 90, height: 120),
            ),
            // Informations du film
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(film.titre,
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Text(film.realisateur,
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: theme.colorScheme.secondary)),
                    const SizedBox(height: 6),
                    // Genres sous forme de puces
                    Wrap(
                      spacing: 4,
                      children: film.genres
                          .take(2)
                          .map((g) => _puce(g, theme))
                          .toList(),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.star, size: 16, color: theme.colorScheme.secondary),
                        const SizedBox(width: 4),
                        Text('${film.note}',
                            style: theme.textTheme.bodySmall),
                        const Spacer(),
                        Text(film.dureeFormatee,
                            style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Bouton favori
            IconButton(
              icon: Icon(
                film.estFavori ? Icons.favorite : Icons.favorite_border,
                color: film.estFavori ? Colors.red : null,
              ),
              onPressed: onFavoriTap,
            ),
          ],
        ),
      ),
    );
  }

  /// Affichage en mode grille (vertical)
  Widget _construireGrille(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Affiche avec badge favori via Stack
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(12)),
                    child: _imageFilm(),
                  ),
                  // Badge favori en superposition
                  Positioned(
                    top: 6,
                    right: 6,
                    child: GestureDetector(
                      onTap: onFavoriTap,
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.black54,
                        child: Icon(
                          film.estFavori ? Icons.favorite : Icons.favorite_border,
                          size: 18,
                          color: film.estFavori ? Colors.red : Colors.white,
                        ),
                      ),
                    ),
                  ),
                  // Badge note en bas à gauche
                  Positioned(
                    bottom: 6,
                    left: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star, size: 12,
                              color: theme.colorScheme.secondary),
                          const SizedBox(width: 2),
                          Text('${film.note}',
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 11)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Titre et réalisateur
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(film.titre,
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  Text(film.annee.toString(),
                      style: theme.textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Image du film avec placeholder et gestion d'erreur
  Widget _imageFilm({double? width, double? height}) {
    return CachedNetworkImage(
      imageUrl: film.imageUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
      placeholder: (_, __) => Container(
        color: Colors.grey[300],
        child: const Center(child: CircularProgressIndicator()),
      ),
      errorWidget: (_, __, ___) => Container(
        color: Colors.grey[400],
        child: const Icon(Icons.movie, size: 40, color: Colors.white),
      ),
    );
  }

  /// Puce de genre
  Widget _puce(String texte, ThemeData theme) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(texte,
            style: TextStyle(
                fontSize: 10, color: theme.colorScheme.onPrimaryContainer)),
      );
}
