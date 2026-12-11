import 'package:flutter/material.dart';

import '../models/dish.dart';
import '../state/ulam_state.dart';
import '../utils/time_format.dart';
import '../widgets/empty_state.dart';
import 'order_confirmation_screen.dart';

/// Review the tray and place a pickup order.
class TrayScreen extends StatefulWidget {
  const TrayScreen({super.key});

  @override
  State<TrayScreen> createState() => _TrayScreenState();
}

class _TrayScreenState extends State<TrayScreen> {
  static const List<int> _pickupOptions = [20, 30, 60];

  final _nameController = TextEditingController();
  int _pickupInMinutes = _pickupOptions.first;
  bool _showNameError = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  String _optionLabel(int minutes) =>
      minutes < 60 ? 'In $minutes min' : 'In ${minutes ~/ 60} hr';

  void _placeOrder() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _showNameError = true);
      return;
    }
    final now = DateTime.now();
    final order = UlamScope.read(context).placeOrder(
      customerName: name,
      pickupAt: now.add(Duration(minutes: _pickupInMinutes)),
      now: now,
    );
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => OrderConfirmationScreen(order: order),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = UlamScope.of(context);
    final lines = state.trayLines;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your tray'),
        actions: [
          if (lines.isNotEmpty)
            TextButton(
              onPressed: state.clearTray,
              child: const Text('Clear'),
            ),
        ],
      ),
      body: lines.isEmpty
          ? const EmptyState(
              icon: Icons.shopping_bag_outlined,
              message: 'Your tray is empty',
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final line in lines) _TrayLineTile(line: line),
                const Divider(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: Text('Total (${state.trayItemCount} items)',
                          style: theme.textTheme.titleMedium),
                    ),
                    Text(formatPeso(state.trayTotal),
                        style: theme.textTheme.titleLarge),
                  ],
                ),
                const SizedBox(height: 24),
                Text('Pickup details', style: theme.textTheme.titleMedium),
                const SizedBox(height: 12),
                TextField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    labelText: 'Name for the order',
                    border: const OutlineInputBorder(),
                    errorText: _showNameError ? 'Please enter a name' : null,
                  ),
                  onChanged: (_) {
                    if (_showNameError) setState(() => _showNameError = false);
                  },
                ),
                const SizedBox(height: 16),
                Text('Pickup time', style: theme.textTheme.labelLarge),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final minutes in _pickupOptions)
                      ChoiceChip(
                        label: Text(_optionLabel(minutes)),
                        selected: _pickupInMinutes == minutes,
                        onSelected: (_) =>
                            setState(() => _pickupInMinutes = minutes),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Ready by about ${formatClock(DateTime.now().add(Duration(minutes: _pickupInMinutes)))}. '
                  'Pay at the counter when you pick up.',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
      bottomNavigationBar: lines.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: FilledButton.icon(
                  onPressed: _placeOrder,
                  icon: const Icon(Icons.storefront),
                  label: Text(
                      'Place pickup order · ${formatPeso(state.trayTotal)}'),
                ),
              ),
            ),
    );
  }
}

class _TrayLineTile extends StatelessWidget {
  const _TrayLineTile({required this.line});

  final OrderLine line;

  @override
  Widget build(BuildContext context) {
    final state = UlamScope.read(context);
    final dish = line.dish;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: dish.category.color.withValues(alpha: 0.15),
            child: Icon(dish.category.icon, color: dish.category.color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(dish.name),
                Text('${formatPeso(dish.price)} each',
                    style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Remove one ${dish.name}',
            icon: Icon(line.quantity == 1
                ? Icons.delete_outline
                : Icons.remove_circle_outline),
            onPressed: () => state.setQuantity(dish, line.quantity - 1),
          ),
          Text('${line.quantity}'),
          IconButton(
            tooltip: 'Add one ${dish.name}',
            icon: const Icon(Icons.add_circle_outline),
            onPressed: line.quantity >= UlamState.maxQuantity
                ? null
                : () => state.setQuantity(dish, line.quantity + 1),
          ),
          SizedBox(
            width: 64,
            child: Text(formatPeso(line.subtotal), textAlign: TextAlign.end),
          ),
        ],
      ),
    );
  }
}
