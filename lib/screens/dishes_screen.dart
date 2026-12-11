import 'package:flutter/material.dart';

import '../data/sample_dishes.dart';
import '../widgets/empty_state.dart';
import '../widgets/tab_page.dart';
import 'dish_detail_screen.dart';

class DishesScreen extends StatefulWidget {
  const DishesScreen({super.key});

  @override
  State<DishesScreen> createState() => _DishesScreenState();
}

class _DishesScreenState extends State<DishesScreen> {
  // Kept in memory only: the list resets to these starter dishes
  // when the app restarts.
  final List<String> _dishes = [
    'Chicken Adobo',
    'Sinigang na Baboy',
    'Kare-Kare',
    'Sisig',
    'Tinolang Manok',
    'Bistek Tagalog',
    'Pinakbet',
    'Lechon Kawali',
    'Menudo',
    'Beef Caldereta',
    'Chicken Afritada',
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

    final exists = _dishes.any((d) => d.toLowerCase() == trimmed.toLowerCase());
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
    final count = _dishes.length;
    return TabPage(
      title: 'Dishes',
      subtitle: count == 0 ? null : '$count ${count == 1 ? 'dish' : 'dishes'}',
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addDish,
        icon: const Icon(Icons.add),
        label: const Text('Add dish'),
      ),
      slivers: [
        if (_dishes.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyState(
              icon: Icons.restaurant_menu,
              message: 'No dishes yet',
              hint: 'Tap "Add dish" to start your ulam list.',
            ),
          )
        else
          SliverPadding(
            // Bottom padding keeps the last card clear of the button.
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
            sliver: SliverList.separated(
              itemCount: _dishes.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) => _DishCard(
                name: _dishes[index],
                onDelete: () => _deleteDish(index),
              ),
            ),
          ),
      ],
    );
  }
}

/// One dish in the list: tap to see its recipe, swipe left or tap the
/// bin to delete.
class _DishCard extends StatelessWidget {
  const _DishCard({required this.name, required this.onDelete});

  final String name;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    // Give each dish a stable accent color based on its name.
    final accents = [
      (scheme.primaryContainer, scheme.onPrimaryContainer),
      (scheme.secondaryContainer, scheme.onSecondaryContainer),
      (scheme.tertiaryContainer, scheme.onTertiaryContainer),
    ];
    final recipe = dishNamed(name);
    final (bg, fg) = accents[name.codeUnits.fold(0, (a, b) => a + b) % 3];

    return Dismissible(
      key: ValueKey(name),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        decoration: BoxDecoration(
          color: scheme.error,
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Delete',
              style: TextStyle(
                color: scheme.onError,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.delete, color: scheme.onError),
          ],
        ),
      ),
      child: Card(
        child: ListTile(
          contentPadding: const EdgeInsets.fromLTRB(12, 6, 4, 6),
          leading: CircleAvatar(
            radius: 22,
            backgroundColor: bg,
            child: Text(
              name.characters.first.toUpperCase(),
              style: TextStyle(color: fg, fontWeight: FontWeight.w700),
            ),
          ),
          title: Text(
            name,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: Text(
            recipe == null ? 'No recipe yet' : 'Tap for ingredients and steps',
          ),
          onTap: recipe == null ? null : () => openDish(context, recipe),
          trailing: IconButton(
            tooltip: 'Delete',
            icon: Icon(Icons.delete_outline, color: scheme.onSurfaceVariant),
            onPressed: onDelete,
          ),
        ),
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
