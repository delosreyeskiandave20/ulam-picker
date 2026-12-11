import 'package:flutter/material.dart';

import '../widgets/tab_page.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TabPage.empty(
      title: 'Categories',
      icon: Icons.category,
      message: 'No categories yet',
      hint: 'Group your dishes, like pork, chicken, or gulay.',
    );
  }
}
