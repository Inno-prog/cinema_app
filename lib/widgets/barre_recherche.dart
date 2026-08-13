import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../donnees/fournisseur_app.dart';
import '../donnees/donnees_films.dart';

/// Widget réutilisable — barre de recherche + filtre par genre
/// Communique directement avec le FournisseurApp via Provider
class BarreRecherche extends StatefulWidget {
  const BarreRecherche({super.key});

  @override
  State<BarreRecherche> createState() => _BarreRechercheState();
}

class _BarreRechercheState extends State<BarreRecherche> {
  final _controleur = TextEditingController();

  @override
  void dispose() {
    _controleur.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fournisseur = context.watch<FournisseurApp>();

    return Column(
      children: [
        // Champ de recherche textuel
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
          child: TextField(
            controller: _controleur,
            decoration: InputDecoration(
              hintText: 'Rechercher un film ou un réalisateur...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _controleur.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _controleur.clear();
                        fournisseur.mettreAJourRecherche('');
                      },
                    )
                  : null,
            ),
            onChanged: fournisseur.mettreAJourRecherche,
          ),
        ),
        // Filtre par genre — liste horizontale de chips
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: DonneesFilms.tousLesGenres.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final genre = DonneesFilms.tousLesGenres[index];
              final estSelectionne = fournisseur.genreSelectionne == genre;
              return FilterChip(
                label: Text(genre),
                selected: estSelectionne,
                onSelected: (_) => fournisseur.mettreAJourGenre(genre),
              );
            },
          ),
        ),
      ],
    );
  }
}
