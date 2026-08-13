import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../donnees/fournisseur_app.dart';
import '../widgets/carte_film.dart';
import '../widgets/barre_recherche.dart';
import '../widgets/barre_navigation.dart';

/// Écran d'accueil — liste/grille des films avec recherche et filtres
class EcranAccueil extends StatefulWidget {
  const EcranAccueil({super.key});

  @override
  State<EcranAccueil> createState() => _EcranAccueilState();
}

class _EcranAccueilState extends State<EcranAccueil> {
  // Bascule entre affichage liste et grille
  bool _afficherEnGrille = false;

  @override
  Widget build(BuildContext context) {
    final fournisseur = context.watch<FournisseurApp>();
    final films = fournisseur.filmsFiltres;

    // Responsive : grille adaptée selon la largeur de l'écran
    final largeur = MediaQuery.of(context).size.width;
    final colonnes = largeur > 600 ? 3 : 2;

    return Scaffold(
      appBar: AppBar(
        title: const Text('🎬 CinéApp'),
        actions: [
          // Bascule liste / grille
          IconButton(
            icon: Icon(_afficherEnGrille ? Icons.list : Icons.grid_view),
            tooltip: _afficherEnGrille ? 'Vue liste' : 'Vue grille',
            onPressed: () => setState(() => _afficherEnGrille = !_afficherEnGrille),
          ),
          // Bascule thème clair / sombre
          IconButton(
            icon: Icon(fournisseur.modeNuit ? Icons.light_mode : Icons.dark_mode),
            tooltip: 'Changer le thème',
            onPressed: fournisseur.basculerTheme,
          ),
          // Accès aux favoris
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Mes favoris',
            onPressed: () => context.push('/favoris'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Barre de recherche et filtres (widget réutilisable)
          const BarreRecherche(),
          // Compteur de résultats
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${films.length} film${films.length > 1 ? 's' : ''} trouvé${films.length > 1 ? 's' : ''}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
          // Liste ou grille des films
          Expanded(
            child: films.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.search_off, size: 64, color: Colors.grey),
                        SizedBox(height: 12),
                        Text('Aucun film trouvé',
                            style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  )
                : _afficherEnGrille
                    ? GridView.builder(
                        padding: const EdgeInsets.all(12),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: colonnes,
                          childAspectRatio: 0.6,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                        itemCount: films.length,
                        itemBuilder: (context, index) => CarteFilm(
                          film: films[index],
                          afficherEnGrille: true,
                          onTap: () => context.push('/film/${films[index].id}'),
                          onFavoriTap: () =>
                              fournisseur.basculerFavori(films[index].id),
                        ),
                      )
                    : ListView.builder(
                        itemCount: films.length,
                        itemBuilder: (context, index) => CarteFilm(
                          film: films[index],
                          onTap: () => context.push('/film/${films[index].id}'),
                          onFavoriTap: () =>
                              fournisseur.basculerFavori(films[index].id),
                        ),
                      ),
          ),
        ],
      ),
      bottomNavigationBar: BarreNavigation(
        indexSelectionne: 0,
        onSelection: (index) {
          switch (index) {
            case 0:
              // déjà sur accueil
              break;
            case 1:
              context.push('/favoris');
              break;
            case 2:
              context.push('/avis');
              break;
            case 3:
              context.push('/parametres');
              break;
          }
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/avis'),
        icon: const Icon(Icons.rate_review),
        label: const Text('Donner un avis'),
      ),
    );
  }
}
