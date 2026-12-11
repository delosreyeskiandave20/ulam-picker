import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: const EmptyState(
        icon: Icons.category,
        message: 'No categories yet',
        hint: 'Group your dishes, like pork, chicken, or gulay.',
      ),
    );
  }
}
