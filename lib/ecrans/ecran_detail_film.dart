import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../donnees/fournisseur_app.dart';
import '../modeles/film.dart';
import '../modeles/avis.dart';
import '../widgets/indicateur_note.dart';

/// Écran de détail d'un film — reçoit l'id du film en paramètre via GoRouter
class EcranDetailFilm extends StatelessWidget {
  final String filmId;

  const EcranDetailFilm({super.key, required this.filmId});

  @override
  Widget build(BuildContext context) {
    final fournisseur = context.watch<FournisseurApp>();
    final film = fournisseur.obtenirFilmParId(filmId);

    // Film introuvable
    if (film == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Film introuvable')),
        body: const Center(child: Text('Ce film n\'existe pas.')),
      );
    }

    final avis = fournisseur.avisDeFilm(filmId);
    final largeur = MediaQuery.of(context).size.width;
    final estTablette = largeur > 600;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // AppBar avec image en fond (SliverAppBar)
          SliverAppBar(
            expandedHeight: estTablette ? 350 : 280,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(film.titre,
                  style: const TextStyle(
                      shadows: [Shadow(blurRadius: 4, color: Colors.black)])),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Image de fond
                  CachedNetworkImage(
                    imageUrl: film.imageUrl,
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) =>
                        Container(color: Colors.grey[800]),
                  ),
                  // Dégradé pour lisibilité du titre
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black87],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              // Bouton favori dans l'AppBar
              IconButton(
                icon: Icon(
                  film.estFavori ? Icons.favorite : Icons.favorite_border,
                  color: film.estFavori ? Colors.red : Colors.white,
                ),
                onPressed: () => fournisseur.basculerFavori(filmId),
              ),
            ],
          ),

          // Contenu du détail
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(estTablette ? 24 : 16),
              child: estTablette
                  ? _contenuTablette(context, film, avis)
                  : _contenuMobile(context, film, avis),
            ),
          ),
        ],
      ),
      // Bouton pour laisser un avis sur ce film
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/avis?filmId=$filmId'),
        icon: const Icon(Icons.rate_review),
        label: const Text('Laisser un avis'),
      ),
    );
  }

  /// Mise en page mobile (colonne)
  Widget _contenuMobile(BuildContext context, Film film, List<Avis> avis) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _infosGenerales(context, film),
        const SizedBox(height: 16),
        _sectionSynopsis(context, film),
        const SizedBox(height: 16),
        _sectionAvis(context, avis),
        const SizedBox(height: 80), // espace pour le FAB
      ],
    );
  }

  /// Mise en page tablette (ligne)
  Widget _contenuTablette(BuildContext context, Film film, List<Avis> avis) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _infosGenerales(context, film)),
        const SizedBox(width: 24),
        Expanded(
          child: Column(
            children: [
              _sectionSynopsis(context, film),
              const SizedBox(height: 16),
              _sectionAvis(context, avis),
            ],
          ),
        ),
      ],
    );
  }

  /// Bloc informations générales
  Widget _infosGenerales(BuildContext context, Film film) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IndicateurNote(note: film.note, taille: 24),
            const SizedBox(height: 12),
            _ligneInfo(Icons.person, 'Réalisateur', film.realisateur, theme),
            _ligneInfo(Icons.calendar_today, 'Année', '${film.annee}', theme),
            _ligneInfo(Icons.timer, 'Durée', film.dureeFormatee, theme),
            const SizedBox(height: 8),
            // Genres
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: film.genres
                  .map((g) => Chip(
                        label: Text(g),
                        visualDensity: VisualDensity.compact,
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _ligneInfo(IconData icone, String label, String valeur, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icone, size: 18, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Text('$label : ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(valeur)),
        ],
      ),
    );
  }

  /// Bloc synopsis
  Widget _sectionSynopsis(BuildContext context, Film film) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Synopsis',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(film.synopsis,
                style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }

  /// Bloc avis utilisateurs
  Widget _sectionAvis(BuildContext context, List<Avis> avis) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Avis (${avis.length})',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (avis.isEmpty)
              const Text('Aucun avis pour ce film. Soyez le premier !',
                  style: TextStyle(color: Colors.grey))
            else
              ...avis.map((a) => _carteAvis(context, a)),
          ],
        ),
      ),
    );
  }

  Widget _carteAvis(BuildContext context, Avis avis) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(avis.nom,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const Spacer(),
              IndicateurNote(note: avis.note, taille: 14),
            ],
          ),
          const SizedBox(height: 4),
          Text(avis.commentaire),
          const Divider(),
        ],
      ),
    );
  }
}
