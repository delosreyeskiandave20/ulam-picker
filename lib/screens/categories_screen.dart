import 'package:flutter/material.dart';

import '../data/sample_dishes.dart';
import '../models/dish.dart';
import '../state/ulam_state.dart';
import 'category_dishes_screen.dart';
import 'dish_detail_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = UlamScope.of(context);
    final recent = state.recentlyViewed;

    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: CustomScrollView(
        slivers: [
          if (recent.isNotEmpty) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text('Recently viewed',
                          style: theme.textTheme.titleMedium),
                    ),
                    TextButton(
                      onPressed: state.clearRecentlyViewed,
                      child: const Text('Clear'),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 48,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: recent.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final dish = recent[index];
                    return ActionChip(
                      avatar: Icon(dish.category.icon,
                          size: 18, color: dish.category.color),
                      label: Text(dish.name),
                      onPressed: () => openDish(context, dish),
                    );
                  },
                ),
              ),
            ),
          ],
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text('Browse by category',
                  style: theme.textTheme.titleMedium),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(12),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 220,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 0.95,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) =>
                  _CategoryCard(category: categories[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category});

  final UlamCategory category;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final count = dishesIn(category).length;
    return Card(
      clipBehavior: Clip.antiAlias,
      color: category.color.withValues(alpha: 0.12),
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => CategoryDishesScreen(category: category),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(category.icon, size: 48, color: category.color),
              const SizedBox(height: 8),
              Text(category.name, style: theme.textTheme.titleMedium),
              Text(
                category.tagalogName,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 4),
              Text('$count dishes', style: theme.textTheme.labelSmall),
            ],
          ),
        ),
      ),
    );
  }
}
