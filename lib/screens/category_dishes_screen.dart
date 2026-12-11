import 'dart:math';

import 'package:flutter/material.dart';

import '../data/sample_dishes.dart';
import '../models/dish.dart';
import 'dish_detail_screen.dart';

/// Lists the dishes in one category.
class CategoryDishesScreen extends StatelessWidget {
  const CategoryDishesScreen({super.key, required this.category});

  final UlamCategory category;

  @override
  Widget build(BuildContext context) {
    final items = dishesIn(category);
    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(24),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text('${category.tagalogName} · ${items.length} dishes'),
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final dish = items[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: category.color.withValues(alpha: 0.15),
                child: Icon(category.icon, color: category.color),
              ),
              title: Text(dish.name),
              subtitle: Text(
                dish.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Text('${dish.cookMinutes} min'),
              onTap: () => openDish(context, dish),
            ),
          );
        },
      ),
      floatingActionButton: items.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: () =>
                  openDish(context, items[Random().nextInt(items.length)]),
              icon: const Icon(Icons.casino),
              label: const Text('Surprise me'),
            ),
    );
  }
}
