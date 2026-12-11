import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';

class DishesScreen extends StatefulWidget {
  const DishesScreen({super.key});

  @override
  State<DishesScreen> createState() => _DishesScreenState();
}

class _DishesScreenState extends State<DishesScreen> {
  // Kept in memory only: the list resets to these starter dishes
  // when the app restarts.
  final List<String> _dishes = [
    'Adobong Manok',
    'Sinigang na Baboy',
    'Kare-Kare',
    'Sisig',
    'Tinola',
    'Bistek Tagalog',
    'Pinakbet',
    'Lechon Kawali',
    'Menudo',
    'Caldereta',
    'Afritada',
    'Nilagang Baka',
    'Ginataang Kalabasa',
    'Pork Giniling',
    'Daing na Bangus',
    'Tortang Talong',
  ];

  Future<void> _addDish() async {
    final name = await showDialog<String>(
      context: context,
      builder: (_) => const _AddDishDialog(),
    );
    if (name == null) return;

    final trimmed = name.trim();
    if (trimmed.isEmpty) return;

    final exists =
        _dishes.any((d) => d.toLowerCase() == trimmed.toLowerCase());
    if (exists) {
      _showMessage('"$trimmed" is already in your list');
      return;
    }

    setState(() => _dishes.add(trimmed));
  }

  void _deleteDish(int index) {
    final removed = _dishes[index];
    setState(() => _dishes.removeAt(index));

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted "$removed"'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => setState(
              () => _dishes.insert(index.clamp(0, _dishes.length), removed),
            ),
          ),
        ),
      );
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Dishes')),
      body: _dishes.isEmpty
          ? const EmptyState(
              icon: Icons.restaurant_menu,
              message: 'No dishes yet',
              hint: 'Tap "Add dish" to start your ulam list.',
            )
          : ListView.separated(
              padding: const EdgeInsets.only(bottom: 88),
              itemCount: _dishes.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final dish = _dishes[index];
                return Dismissible(
                  key: ValueKey(dish),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: theme.colorScheme.error,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Icon(Icons.delete, color: theme.colorScheme.onError),
                  ),
                  onDismissed: (_) => _deleteDish(index),
                  child: ListTile(
                    leading: const Icon(Icons.rice_bowl_outlined),
                    title: Text(dish),
                    trailing: IconButton(
                      tooltip: 'Delete',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => _deleteDish(index),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addDish,
        icon: const Icon(Icons.add),
        label: const Text('Add dish'),
      ),
    );
  }
}

/// Dialog asking for a dish name. Pops with the entered name, or null.
class _AddDishDialog extends StatefulWidget {
  const _AddDishDialog();

  @override
  State<_AddDishDialog> createState() => _AddDishDialogState();
}

class _AddDishDialogState extends State<_AddDishDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() => Navigator.of(context).pop(_controller.text);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add dish'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textCapitalization: TextCapitalization.words,
        decoration: const InputDecoration(
          labelText: 'Dish name',
          hintText: 'e.g. Adobo',
        ),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ListenableBuilder(
          listenable: _controller,
          builder: (context, _) => FilledButton(
            onPressed: _controller.text.trim().isEmpty ? null : _submit,
            child: const Text('Add'),
          ),
        ),
      ],
    );
  }
}
