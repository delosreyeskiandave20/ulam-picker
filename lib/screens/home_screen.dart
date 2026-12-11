import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Ulam Picker')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.rice_bowl, size: 96, color: theme.colorScheme.primary),
              const SizedBox(height: 16),
              Text('Ano ang ulam natin?', style: theme.textTheme.headlineSmall),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.casino),
                label: const Text('Pick an ulam'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
