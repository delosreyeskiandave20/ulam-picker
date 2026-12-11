import 'dart:math';

import 'package:flutter/material.dart';

import '../data/sample_dishes.dart';
import '../models/dish.dart';
import '../state/ulam_state.dart';
import '../widgets/dish_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/tray_bar.dart';
import '../widgets/tray_button.dart';
import 'category_dishes_screen.dart';
import 'dish_detail_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Dishes whose name, category or ingredients contain the query.
  List<Dish> get _searchResults {
    final q = _query.toLowerCase();
    return [
      for (final dish in dishes)
        if (dish.name.toLowerCase().contains(q) ||
            dish.category.name.toLowerCase().contains(q) ||
            dish.category.tagalogName.toLowerCase().contains(q) ||
            dish.ingredients.any((i) => i.toLowerCase().contains(q)))
          dish,
    ];
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  @override
  Widget build(BuildContext context) {
    final searching = _query.trim().isNotEmpty;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
        actions: const [TrayButton()],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: SearchBar(
                controller: _searchController,
                hintText: 'Search dishes or ingredients',
                leading: const Icon(Icons.search),
                elevation: const WidgetStatePropertyAll(0),
                trailing: [
                  if (searching)
                    IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close),
                      onPressed: _clearSearch,
                    ),
                ],
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
          ),
          if (searching) ..._buildSearchResults() else ..._buildBrowse(),
        ],
      ),
      bottomNavigationBar: const TrayBar(),
    );
  }

  List<Widget> _buildSearchResults() {
    final results = _searchResults;
    if (results.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: EmptyState(
            icon: Icons.search_off,
            message: 'No dishes match "${_query.trim()}"',
          ),
        ),
      ];
    }
    return [
      _SectionHeader(
          '${results.length} ${results.length == 1 ? 'dish' : 'dishes'} found'),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
        sliver: SliverList.builder(
          itemCount: results.length,
          itemBuilder: (context, index) =>
              DishCard(dish: results[index], showCategory: true),
        ),
      ),
    ];
  }

  List<Widget> _buildBrowse() {
    final state = UlamScope.of(context);
    final recent = state.recentlyViewed;
    return [
      if (recent.isNotEmpty) ...[
        _SectionHeader(
          'Recently viewed',
          action: TextButton(
            onPressed: state.clearRecentlyViewed,
            child: const Text('Clear'),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 112,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: recent.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, index) =>
                  _RecentDishCard(dish: recent[index]),
            ),
          ),
        ),
      ],
      const _SectionHeader('Browse by category'),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
        sliver: SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 240,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) =>
              _CategoryCard(category: categories[index]),
        ),
      ),
    ];
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title, {this.action});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 12, action == null ? 16 : 8, 8),
        child: Row(
          children: [
            Expanded(
              child: Text(title,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w600)),
            ),
            ?action,
          ],
        ),
      ),
    );
  }
}

class _RecentDishCard extends StatelessWidget {
  const _RecentDishCard({required this.dish});

  final Dish dish;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = dish.category.color;
    return SizedBox(
      width: 140,
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => openDish(context, dish),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: color.withValues(alpha: 0.15),
                  child: Icon(dish.category.icon, size: 20, color: color),
                ),
                const Spacer(),
                Text(
                  dish.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall,
                ),
                Text(formatPeso(dish.price),
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: theme.colorScheme.primary)),
              ],
            ),
          ),
        ),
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
    final items = dishesIn(category);
    final fromPrice =
        items.isEmpty ? null : items.map((d) => d.price).reduce(min);

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => CategoryDishesScreen(category: category),
          ),
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                category.color.withValues(alpha: 0.28),
                category.color.withValues(alpha: 0.08),
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -12,
                bottom: -12,
                child: Icon(category.icon,
                    size: 96, color: category.color.withValues(alpha: 0.18)),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: theme.colorScheme.surface,
                      child: Icon(category.icon, color: category.color),
                    ),
                    const Spacer(),
                    Text(category.name,
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    Text(
                      category.tagalogName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      fromPrice == null
                          ? 'No dishes yet'
                          : '${items.length} dishes · from ${formatPeso(fromPrice)}',
                      style: theme.textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
