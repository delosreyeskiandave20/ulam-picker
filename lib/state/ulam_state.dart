import 'package:flutter/widgets.dart';

import '../models/dish.dart';

/// A dish the customer picked, and when.
class PickRecord {
  const PickRecord({required this.dish, required this.pickedAt});

  final Dish dish;
  final DateTime pickedAt;
}

/// What the customer has browsed and picked during this session.
class UlamState extends ChangeNotifier {
  static const int maxRecentlyViewed = 10;

  final List<Dish> _recentlyViewed = [];
  final List<PickRecord> _picks = [];

  /// Most recently viewed first, no duplicates.
  List<Dish> get recentlyViewed => List.unmodifiable(_recentlyViewed);

  /// Most recent pick first.
  List<PickRecord> get picks => List.unmodifiable(_picks);

  void markViewed(Dish dish) {
    _recentlyViewed
      ..remove(dish)
      ..insert(0, dish);
    if (_recentlyViewed.length > maxRecentlyViewed) {
      _recentlyViewed.removeLast();
    }
    notifyListeners();
  }

  void pick(Dish dish, {DateTime? at}) {
    _picks.insert(0, PickRecord(dish: dish, pickedAt: at ?? DateTime.now()));
    notifyListeners();
  }

  void clearRecentlyViewed() {
    _recentlyViewed.clear();
    notifyListeners();
  }
}

/// Makes [UlamState] available to every screen below it.
class UlamScope extends InheritedNotifier<UlamState> {
  const UlamScope({
    super.key,
    required UlamState super.notifier,
    required super.child,
  });

  /// Use in build methods: rebuilds the caller when the state changes.
  static UlamState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<UlamScope>()!.notifier!;

  /// Use in callbacks: reads the state without subscribing to changes.
  static UlamState read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<UlamScope>()!.notifier!;
}
