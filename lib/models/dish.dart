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
    required this.price,
    required this.ingredients,
    required this.steps,
  });

  final String id;
  final String name;
  final UlamCategory category;
  final String description;
  final int cookMinutes;

  /// Price of one serving, in pesos.
  final int price;
  final List<String> ingredients;

  /// Cooking instructions, in order.
  final List<String> steps;
}

/// Formats a peso amount, e.g. 1250 -> "₱1,250".
String formatPeso(int amount) {
  final digits = amount.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  return '₱$buffer';
}
