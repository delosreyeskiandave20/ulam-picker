import 'package:flutter/material.dart';

import '../models/dish.dart';
import '../screens/dish_detail_screen.dart';
import '../state/ulam_state.dart';

/// A dish in a list: tap to open it, add to the tray right from the card.
class DishCard extends StatelessWidget {
  const DishCard({super.key, required this.dish, this.showCategory = false});

  final Dish dish;

  /// Show the category name, for lists that mix categories (search).
  final bool showCategory;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = dish.category.color;
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: InkWell(
        onTap: () => openDish(context, dish),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(dish.category.icon, color: color, size: 32),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(dish.name, style: theme.textTheme.titleMedium),
                    if (showCategory)
                      Text(dish.category.name,
                          style: theme.textTheme.labelSmall
                              ?.copyWith(color: color)),
                    const SizedBox(height: 2),
                    Text(
                      dish.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(
                          formatPeso(dish.price),
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(Icons.timer_outlined,
                            size: 14, color: theme.colorScheme.outline),
                        const SizedBox(width: 2),
                        Text('${dish.cookMinutes} min',
                            style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _QuantityControl(dish: dish),
            ],
          ),
        ),
      ),
    );
  }
}

/// "+" when the dish isn't in the tray, otherwise "− n +".
class _QuantityControl extends StatelessWidget {
  const _QuantityControl({required this.dish});

  final Dish dish;

  @override
  Widget build(BuildContext context) {
    final state = UlamScope.of(context);
    final qty = state.quantityInTray(dish);

    if (qty == 0) {
      return IconButton.filledTonal(
        tooltip: 'Add ${dish.name} to tray',
        icon: const Icon(Icons.add),
        onPressed: () => state.addToTray(dish),
      );
    }

    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: 'Add one ${dish.name}',
            icon: const Icon(Icons.add),
            onPressed: qty >= UlamState.maxQuantity
                ? null
                : () => state.setQuantity(dish, qty + 1),
          ),
          Text('$qty',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: scheme.onPrimaryContainer)),
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: 'Remove one ${dish.name}',
            icon: Icon(qty == 1 ? Icons.delete_outline : Icons.remove),
            onPressed: () => state.setQuantity(dish, qty - 1),
          ),
        ],
      ),
    );
  }
}
