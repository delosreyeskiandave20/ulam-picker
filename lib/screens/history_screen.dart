import 'package:flutter/material.dart';

import '../widgets/tab_page.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TabPage.empty(
      title: 'History',
      icon: Icons.history,
      message: 'No history yet',
      hint: 'Ulam you pick will be listed here.',
    );
  }
}
