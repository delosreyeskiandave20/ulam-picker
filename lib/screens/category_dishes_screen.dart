import 'dart:math';

import 'package:flutter/material.dart';

import '../data/sample_dishes.dart';
import '../models/dish.dart';
import '../widgets/dish_card.dart';
import '../widgets/tray_bar.dart';
import '../widgets/tray_button.dart';
import 'dish_detail_screen.dart';

enum _SortBy {
  recommended('Recommended', Icons.thumb_up_alt_outlined),
  price('Lowest price', Icons.payments_outlined),
  quickest('Quickest', Icons.timer_outlined);

  const _SortBy(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Lists the dishes in one category.
class CategoryDishesScreen extends StatefulWidget {
  const CategoryDishesScreen({super.key, required this.category});

  final UlamCategory category;

  @override
  State<CategoryDishesScreen> createState() => _CategoryDishesScreenState();
}

class _CategoryDishesScreenState extends State<CategoryDishesScreen> {
  _SortBy _sortBy = _SortBy.recommended;

  List<Dish> get _sortedDishes {
    final items = dishesIn(widget.category);
    switch (_sortBy) {
      case _SortBy.recommended:
        break;
      case _SortBy.price:
        items.sort((a, b) => a.price.compareTo(b.price));
      case _SortBy.quickest:
        items.sort((a, b) => a.cookMinutes.compareTo(b.cookMinutes));
    }
    return items;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final category = widget.category;
    final items = _sortedDishes;
    final prices = items.map((d) => d.price);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 180,
            backgroundColor: Color.alphaBlend(
                category.color.withValues(alpha: 0.18),
                theme.colorScheme.surface),
            actions: const [TrayButton()],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(category.name),
              background: Stack(
                children: [
                  Positioned(
                    right: -24,
                    bottom: -24,
                    child: Icon(category.icon,
                        size: 180,
                        color: category.color.withValues(alpha: 0.25)),
                  ),
                  Positioned(
                    left: 16,
                    bottom: 56,
                    child: Text(
                      items.isEmpty
                          ? category.tagalogName
                          : '${category.tagalogName} · ${items.length} dishes'
                              ' · ${formatPeso(prices.reduce(min))}–'
                              '${formatPeso(prices.reduce(max))}',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
              child: Row(
                children: [
                  for (final option in _SortBy.values)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        avatar: Icon(option.icon, size: 18),
                        label: Text(option.label),
                        selected: _sortBy == option,
                        showCheckmark: false,
                        onSelected: (_) => setState(() => _sortBy = option),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 88),
            sliver: SliverList.builder(
              itemCount: items.length,
              itemBuilder: (context, index) => DishCard(dish: items[index]),
            ),
          ),
        ],
      ),
      floatingActionButton: items.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: () =>
                  openDish(context, items[Random().nextInt(items.length)]),
              icon: const Icon(Icons.casino),
              label: const Text('Surprise me'),
            ),
      bottomNavigationBar: const TrayBar(),
    );
  }
}
