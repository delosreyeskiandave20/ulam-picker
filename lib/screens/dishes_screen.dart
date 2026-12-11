import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';

class DishesScreen extends StatelessWidget {
  const DishesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dishes')),
      body: const EmptyState(
        icon: Icons.restaurant_menu,
        message: 'No dishes yet',
        hint: 'Your ulam list will show up here.',
      ),
    );
  }
}
