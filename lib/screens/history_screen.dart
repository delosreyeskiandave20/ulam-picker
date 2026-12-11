import 'package:flutter/material.dart';

import '../models/dish.dart';
import '../state/ulam_state.dart';
import '../utils/time_format.dart';
import '../widgets/empty_state.dart';
import 'dish_detail_screen.dart';
import 'order_confirmation_screen.dart';

/// Pickup orders the customer placed and dishes they picked to eat.
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = UlamScope.of(context);
    final orders = state.orders;
    final picks = state.picks;

    Widget header(String text) => Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
          child: Text(text, style: theme.textTheme.titleMedium),
        );

    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: orders.isEmpty && picks.isEmpty
          ? const EmptyState(icon: Icons.history, message: 'No history yet')
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                if (orders.isNotEmpty) header('Pickup orders'),
                for (final order in orders)
                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.storefront),
                      ),
                      title: Text('Order #${order.number} · '
                          '${formatPeso(order.total)}'),
                      subtitle: Text('${order.itemCount} items · pick up '
                          '${formatDayAndTime(order.pickupAt)}'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              OrderConfirmationScreen(order: order),
                        ),
                      ),
                    ),
                  ),
                if (picks.isNotEmpty) header('Picked to eat'),
                for (final pick in picks)
                  Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                            pick.dish.category.color.withValues(alpha: 0.15),
                        child: Icon(pick.dish.category.icon,
                            color: pick.dish.category.color),
                      ),
                      title: Text(pick.dish.name),
                      subtitle: Text('${pick.dish.category.name} · '
                          '${formatDayAndTime(pick.pickedAt)}'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => openDish(context, pick.dish),
                    ),
                  ),
              ],
            ),
    );
  }
}
