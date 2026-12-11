import 'package:flutter/material.dart';

import '../models/dish.dart';
import '../state/ulam_state.dart';
import '../utils/time_format.dart';

/// Shown after placing an order, and when opening one from History.
class OrderConfirmationScreen extends StatelessWidget {
  const OrderConfirmationScreen({super.key, required this.order});

  final PickupOrder order;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text('Order #${order.number}')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Icon(Icons.check_circle, size: 72, color: theme.colorScheme.primary),
          const SizedBox(height: 12),
          Text(
            'Salamat, ${order.customerName}!',
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 4),
          Text(
            'Your order is placed. Pick it up at '
            '${formatDayAndTime(order.pickupAt)} and pay at the counter.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Order #${order.number}',
                      style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  for (final line in order.lines)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Expanded(
                              child:
                                  Text('${line.quantity} × ${line.dish.name}')),
                          Text(formatPeso(line.subtotal)),
                        ],
                      ),
                    ),
                  const Divider(height: 24),
                  Row(
                    children: [
                      Expanded(
                          child: Text('Total',
                              style: theme.textTheme.titleMedium)),
                      Text(formatPeso(order.total),
                          style: theme.textTheme.titleMedium),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).popUntil((route) => route.isFirst),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}
