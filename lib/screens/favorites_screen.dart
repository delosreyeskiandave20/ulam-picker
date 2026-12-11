import 'package:flutter/material.dart';

import '../widgets/tab_page.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TabPage.empty(
      title: 'Favorites',
      icon: Icons.favorite,
      message: 'No favorites yet',
      hint: 'Tap the heart on a dish to save it here.',
    );
  }
}
