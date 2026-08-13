import 'package:flutter/material.dart';

class BarreNavigation extends StatelessWidget {
  final int indexSelectionne;
  final Function(int) onSelection;

  const BarreNavigation({
    super.key,
    required this.indexSelectionne,
    required this.onSelection,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: indexSelectionne,
      onTap: onSelection,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favoris'),
        BottomNavigationBarItem(icon: Icon(Icons.rate_review), label: 'Avis'),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Paramètres'),
      ],
    );
  }
}
