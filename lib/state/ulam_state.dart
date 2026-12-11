import 'package:flutter/widgets.dart';

import '../models/dish.dart';

/// A dish the customer picked to eat, and when.
class PickRecord {
  const PickRecord({required this.dish, required this.pickedAt});

  final Dish dish;
  final DateTime pickedAt;
}

/// One line of a tray or order: a dish and how many servings.
class OrderLine {
  const OrderLine({required this.dish, required this.quantity});

  final Dish dish;
  final int quantity;

  int get subtotal => dish.price * quantity;
}

/// A placed order the customer will pick up at the store.
class PickupOrder {
  const PickupOrder({
    required this.number,
    required this.customerName,
    required this.lines,
    required this.placedAt,
    required this.pickupAt,
  });

  final int number;
  final String customerName;
  final List<OrderLine> lines;
  final DateTime placedAt;
  final DateTime pickupAt;

  int get total => lines.fold(0, (sum, line) => sum + line.subtotal);
  int get itemCount => lines.fold(0, (sum, line) => sum + line.quantity);
}

/// What the customer has browsed, picked, put in the tray and ordered
/// during this session.
class UlamState extends ChangeNotifier {
  static const int maxRecentlyViewed = 10;
  static const int maxQuantity = 20;

  final List<Dish> _recentlyViewed = [];
  final List<PickRecord> _picks = [];
  // Insertion order is kept, so the tray lists dishes in the order added.
  final Map<Dish, int> _tray = {};
  final List<PickupOrder> _orders = [];
  int _nextOrderNumber = 1001;

  /// Most recently viewed first, no duplicates.
  List<Dish> get recentlyViewed => List.unmodifiable(_recentlyViewed);

  /// Most recent pick first.
  List<PickRecord> get picks => List.unmodifiable(_picks);

  /// Most recent order first.
  List<PickupOrder> get orders => List.unmodifiable(_orders);

  List<OrderLine> get trayLines => [
        for (final MapEntry(key: dish, value: qty) in _tray.entries)
          OrderLine(dish: dish, quantity: qty),
      ];

  int get trayItemCount => _tray.values.fold(0, (sum, qty) => sum + qty);

  int get trayTotal => _tray.entries
      .fold(0, (sum, entry) => sum + entry.key.price * entry.value);

  int quantityInTray(Dish dish) => _tray[dish] ?? 0;

  void markViewed(Dish dish) {
    _recentlyViewed
      ..remove(dish)
      ..insert(0, dish);
    if (_recentlyViewed.length > maxRecentlyViewed) {
      _recentlyViewed.removeLast();
    }
    notifyListeners();
  }

  void clearRecentlyViewed() {
    _recentlyViewed.clear();
    notifyListeners();
  }

  /// Records that the customer chose [dish] as what to eat.
  void pick(Dish dish, {DateTime? at}) {
    _picks.insert(0, PickRecord(dish: dish, pickedAt: at ?? DateTime.now()));
    notifyListeners();
  }

  void addToTray(Dish dish) => setQuantity(dish, quantityInTray(dish) + 1);

  /// Sets the servings of [dish] in the tray; 0 removes it.
  void setQuantity(Dish dish, int quantity) {
    final clamped = quantity.clamp(0, maxQuantity);
    if (clamped == 0) {
      _tray.remove(dish);
    } else {
      _tray[dish] = clamped;
    }
    notifyListeners();
  }

  void clearTray() {
    _tray.clear();
    notifyListeners();
  }

  /// Turns the tray into a pickup order and empties the tray.
  PickupOrder placeOrder({
    required String customerName,
    required DateTime pickupAt,
    DateTime? now,
  }) {
    if (_tray.isEmpty) {
      throw StateError('Cannot place an order with an empty tray.');
    }
    final order = PickupOrder(
      number: _nextOrderNumber++,
      customerName: customerName,
      lines: trayLines,
      placedAt: now ?? DateTime.now(),
      pickupAt: pickupAt,
    );
    _orders.insert(0, order);
    _tray.clear();
    notifyListeners();
    return order;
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
