import 'package:flutter/material.dart';

/// A group of dishes, e.g. pork dishes or soups.
class UlamCategory {
  const UlamCategory({
    required this.id,
    required this.name,
    required this.tagalogName,
    required this.icon,
    required this.color,
  });

  final String id;
  final String name;
  final String tagalogName;
  final IconData icon;
  final Color color;
}

/// A single ulam the customer can browse and pick.
class Dish {
  const Dish({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.cookMinutes,
    required this.ingredients,
    required this.steps,
  });

  final String id;
  final String name;
  final UlamCategory category;
  final String description;
  final int cookMinutes;
  final List<String> ingredients;

  /// Cooking instructions, in order.
  final List<String> steps;
}
