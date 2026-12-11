import 'package:flutter/material.dart';

import '../models/dish.dart';
import '../state/ulam_state.dart';

/// Records [dish] as viewed and opens its detail screen.
void openDish(BuildContext context, Dish dish) {
  UlamScope.read(context).markViewed(dish);
  Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => DishDetailScreen(dish: dish)));
}

class DishDetailScreen extends StatelessWidget {
  const DishDetailScreen({super.key, required this.dish});

  final Dish dish;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = dish.category.color;
    final pickCount = UlamScope.of(context).picks
        .where((p) => p.dish == dish)
        .length;

    return Scaffold(
      appBar: AppBar(title: Text(dish.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 160,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(dish.category.icon, size: 80, color: color),
          ),
          const SizedBox(height: 16),
          Text(dish.name, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(
                avatar: Icon(dish.category.icon, size: 18, color: color),
                label: Text(dish.category.name),
              ),
              Chip(
                avatar: const Icon(Icons.timer_outlined, size: 18),
                label: Text('${dish.cookMinutes} min'),
              ),
              if (pickCount > 0)
                Chip(
                  avatar: const Icon(Icons.check_circle, size: 18),
                  label: Text('Picked ${pickCount}x'),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(dish.description, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 24),
          Text('Ingredients', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final ingredient in dish.ingredients)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Icon(Icons.circle, size: 8, color: color),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(ingredient, style: theme.textTheme.bodyMedium),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 24),
          Text('How to cook', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final (i, step) in dish.steps.indexed)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundColor: color.withValues(alpha: 0.15),
                    child: Text(
                      '${i + 1}',
                      style: theme.textTheme.labelSmall?.copyWith(color: color),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(step, style: theme.textTheme.bodyMedium),
                  ),
                ],
              ),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: () {
              UlamScope.read(context).pick(dish);
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(
                      'You picked ${dish.name}! See it in History.',
                    ),
                  ),
                );
            },
            icon: const Icon(Icons.check),
            label: const Text('Pick this ulam'),
          ),
        ),
      ),
    );
  }
}
