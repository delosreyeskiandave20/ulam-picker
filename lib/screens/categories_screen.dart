import 'package:flutter/material.dart';

import '../data/sample_dishes.dart';
import '../models/dish.dart';
import '../state/ulam_state.dart';
import '../widgets/tab_page.dart';
import 'category_dishes_screen.dart';
import 'dish_detail_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sectionStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
    );
    final state = UlamScope.of(context);
    final recent = state.recentlyViewed;

    return TabPage(
      title: 'Categories',
      slivers: [
        if (recent.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 12, 4),
              child: Row(
                children: [
                  Expanded(child: Text('Recently viewed', style: sectionStyle)),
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
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: recent.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final dish = recent[index];
                  return ActionChip(
                    avatar: Icon(
                      dish.category.icon,
                      size: 18,
                      color: dish.category.color,
                    ),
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
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
            child: Text('Browse by category', style: sectionStyle),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          sliver: SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.95,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) =>
                _CategoryCard(category: categories[index]),
          ),
        ),
      ],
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
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.18),
                  shape: BoxShape.circle,
                ),
                child: Icon(category.icon, size: 36, color: category.color),
              ),
              const SizedBox(height: 10),
              Text(
                category.name,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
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
