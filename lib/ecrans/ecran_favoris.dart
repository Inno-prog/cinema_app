import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../donnees/fournisseur_app.dart';
import '../widgets/carte_film.dart';
import '../widgets/barre_navigation.dart';

/// Écran des films favoris de l'utilisateur
class EcranFavoris extends StatelessWidget {
  const EcranFavoris({super.key});

  @override
  Widget build(BuildContext context) {
    final fournisseur = context.watch<FournisseurApp>();
    final favoris = fournisseur.favoris;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Favoris'),
        leading: BackButton(onPressed: () => context.pop()),
      ),
      bottomNavigationBar: BarreNavigation(
        indexSelectionne: 1,
        onSelection: (index) {
          switch (index) {
            case 0:
              context.pop();
              break;
            case 1:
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
      body: favoris.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 80,
                      color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text('Aucun favori pour l\'instant',
                      style: TextStyle(color: Colors.grey[600], fontSize: 16)),
                  const SizedBox(height: 8),
                  const Text('Appuyez sur ❤️ pour ajouter un film',
                      style: TextStyle(color: Colors.grey)),
                ],
              ),
            )
          : ListView.builder(
              itemCount: favoris.length,
              itemBuilder: (context, index) => CarteFilm(
                film: favoris[index],
                onTap: () => context.push('/film/${favoris[index].id}'),
                onFavoriTap: () => fournisseur.basculerFavori(favoris[index].id),
              ),
            ),
    );
  }
}
