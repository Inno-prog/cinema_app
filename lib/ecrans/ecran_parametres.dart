import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../donnees/fournisseur_app.dart';
import '../widgets/barre_navigation.dart';

class EcranParametres extends StatelessWidget {
  const EcranParametres({super.key});

  @override
  Widget build(BuildContext context) {
    final fournisseur = context.watch<FournisseurApp>();
    final modeSombre = fournisseur.modeNuit;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres'),
        leading: BackButton(onPressed: () => Navigator.of(context).pop()),
      ),
      bottomNavigationBar: BarreNavigation(
        indexSelectionne: 3,
        onSelection: (index) {
          switch (index) {
            case 0:
              context.go('/');
              break;
            case 1:
              context.push('/favoris');
              break;
            case 2:
              context.push('/avis');
              break;
            case 3:
              break;
          }
        },
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Mode sombre'),
            subtitle: Text(modeSombre ? 'Activé' : 'Désactivé'),
            secondary: Icon(modeSombre ? Icons.dark_mode : Icons.light_mode),
            value: modeSombre,
            onChanged: (v) => fournisseur.basculerTheme(),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('À propos'),
            subtitle: const Text('Cinéma App v1.0 - Certification Flutter'),
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'Cinéma App',
              applicationVersion: '1.0.0',
            ),
          ),
        ],
      ),
    );
  }
}
