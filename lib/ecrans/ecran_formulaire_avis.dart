import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../donnees/fournisseur_app.dart';
import '../modeles/film.dart';
import '../modeles/avis.dart';
import '../widgets/barre_navigation.dart';

/// Écran du formulaire d'avis — peut être ouvert pour un film spécifique ou en général
class EcranFormulaireAvis extends StatefulWidget {
  final String? filmId;

  const EcranFormulaireAvis({super.key, this.filmId});

  @override
  State<EcranFormulaireAvis> createState() => _EcranFormulaireAvisState();
}

class _EcranFormulaireAvisState extends State<EcranFormulaireAvis> {
  final _formKey = GlobalKey<FormState>();
  final _controleurNom = TextEditingController();
  final _controleurEmail = TextEditingController();
  final _controleurCommentaire = TextEditingController();
  double _note = 3;

  @override
  void dispose() {
    _controleurNom.dispose();
    _controleurEmail.dispose();
    _controleurCommentaire.dispose();
    super.dispose();
  }

  void _soumettre() {
    if (_formKey.currentState!.validate()) {
      final fournisseur = context.read<FournisseurApp>();
      final avis = Avis(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        nom: _controleurNom.text.trim(),
        email: _controleurEmail.text.trim(),
        commentaire: _controleurCommentaire.text.trim(),
        note: _note,
        date: DateTime.now(),
      );
      if (widget.filmId != null) {
        fournisseur.ajouterAvis(widget.filmId!, avis);
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Avis soumis avec succès !')),
      );
      _formKey.currentState!.reset();
      setState(() => _note = 3);
    }
  }

  @override
  Widget build(BuildContext context) {
    final fournisseur = context.watch<FournisseurApp>();
    Film? filmCible;
    if (widget.filmId != null) {
      filmCible = fournisseur.obtenirFilmParId(widget.filmId!);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(filmCible != null ? 'Avis sur ${filmCible.titre}' : 'Donner votre avis'),
      ),
      bottomNavigationBar: BarreNavigation(
        indexSelectionne: 2,
        onSelection: (index) {
          switch (index) {
            case 0:
              context.go('/');
              break;
            case 1:
              context.push('/favoris');
              break;
            case 2:
              break;
            case 3:
              context.push('/parametres');
              break;
          }
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (filmCible != null)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Icon(Icons.movie, color: Theme.of(context).colorScheme.primary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            filmCible.titre,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              if (filmCible != null) const SizedBox(height: 16),
              TextFormField(
                controller: _controleurNom,
                decoration: const InputDecoration(
                  labelText: 'Nom complet',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Veuillez entrer votre nom' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _controleurEmail,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Veuillez entrer votre email';
                  if (!v.contains('@')) return 'Email invalide';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _controleurCommentaire,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Commentaire',
                  prefixIcon: Icon(Icons.comment),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Veuillez entrer un commentaire' : null,
              ),
              const SizedBox(height: 16),
              Text('Note : ${_note.toInt()} / 5'),
              Slider(
                value: _note,
                min: 1,
                max: 5,
                divisions: 4,
                label: '${_note.toInt()} / 5',
                onChanged: (v) => setState(() => _note = v),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _soumettre,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                child: const Text('Soumettre'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
