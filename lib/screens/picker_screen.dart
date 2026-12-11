import 'dart:math';

import 'package:flutter/material.dart';

import '../data/sample_dishes.dart';
import '../models/dish.dart';
import '../state/ulam_state.dart';
import '../widgets/tray_bar.dart';
import '../widgets/tray_button.dart';
import 'dish_detail_screen.dart';

/// Optional price ceilings for one serving, in pesos. null means any price.
const List<int?> _budgets = [null, 100, 150];

/// Dishes at or under this many minutes count as quick to cook.
const int _quickMinutes = 45;

/// Picks a random ulam for the customer. They can narrow the choices by
/// category, budget and cooking time, then spin until they like the result.
class PickerScreen extends StatefulWidget {
  const PickerScreen({super.key, this.random});

  /// Source of randomness; pass a seeded one in tests.
  final Random? random;

  @override
  State<PickerScreen> createState() => _PickerScreenState();
}

class _PickerScreenState extends State<PickerScreen>
    with SingleTickerProviderStateMixin {
  static const int _reelSteps = 16;

  late final Random _random = widget.random ?? Random();
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )
    ..addListener(_onSpinTick)
    ..addStatusListener(_onSpinStatus);

  final Set<UlamCategory> _categories = {};
  int? _budget;
  bool _quickOnly = false;

  /// Names flashed by the reel during a spin; the last one is the result.
  List<Dish> _reel = const [];
  int _reelIndex = 0;
  Dish? _result;

  bool get _spinning => _spin.isAnimating;

  List<Dish> get _candidates => [
        for (final dish in dishes)
          if ((_categories.isEmpty || _categories.contains(dish.category)) &&
              (_budget == null || dish.price <= _budget!) &&
              (!_quickOnly || dish.cookMinutes <= _quickMinutes))
            dish,
      ];

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  void _startSpin() {
    final pool = _candidates;
    if (pool.isEmpty) return;

    // Avoid landing on the same dish twice in a row when there is a choice.
    final targets = pool.length > 1 && _result != null
        ? pool.where((d) => d != _result).toList()
        : pool;
    final target = targets[_random.nextInt(targets.length)];

    setState(() {
      _reel = [
        for (var i = 0; i < _reelSteps - 1; i++)
          pool[_random.nextInt(pool.length)],
        target,
      ];
      _reelIndex = 0;
      _result = null;
    });
    _spin.forward(from: 0);
  }

  void _onSpinTick() {
    // Ease out so the reel starts fast and slows to a stop.
    final progress = Curves.easeOutCubic.transform(_spin.value);
    final index = (progress * (_reel.length - 1)).round();
    if (index != _reelIndex) setState(() => _reelIndex = index);
  }

  void _onSpinStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      setState(() {
        _reelIndex = _reel.length - 1;
        _result = _reel.last;
      });
    }
  }

  void _changeFilters(VoidCallback change) {
    setState(() {
      change();
      // A result that no longer fits the filters is cleared.
      if (_result != null && !_candidates.contains(_result)) _result = null;
    });
  }

  void _pickResult(Dish dish) {
    UlamScope.read(context).pick(dish);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text('Kain na! You picked ${dish.name}. See it in History.'),
      ));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final count = _candidates.length;
    final shown = _reel.isEmpty ? null : _reel[_reelIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pick an ulam'),
        actions: const [TrayButton()],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          _Reel(
            dish: shown,
            spinning: _spinning,
            landed: _result != null,
          ),
          const SizedBox(height: 16),
          if (_result != null && !_spinning)
            _ResultActions(
              dish: _result!,
              onPick: () => _pickResult(_result!),
              onAddToTray: () {
                UlamScope.read(context).addToTray(_result!);
                showAddedToTray(context, _result!.name);
              },
              onDetails: () => openDish(context, _result!),
            ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Narrow it down',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              if (_categories.isNotEmpty || _budget != null || _quickOnly)
                TextButton(
                  onPressed: _spinning
                      ? null
                      : () => _changeFilters(() {
                            _categories.clear();
                            _budget = null;
                            _quickOnly = false;
                          }),
                  child: const Text('Reset'),
                ),
            ],
          ),
          const SizedBox(height: 8),
          _FilterSection(
            label: 'Category',
            children: [
              for (final category in categories)
                FilterChip(
                  avatar: Icon(category.icon, size: 18, color: category.color),
                  label: Text(category.name),
                  selected: _categories.contains(category),
                  showCheckmark: false,
                  onSelected: _spinning
                      ? null
                      : (on) => _changeFilters(() => on
                          ? _categories.add(category)
                          : _categories.remove(category)),
                ),
            ],
          ),
          _FilterSection(
            label: 'Budget per serving',
            children: [
              for (final budget in _budgets)
                ChoiceChip(
                  label: Text(
                      budget == null ? 'Any price' : 'Up to ${formatPeso(budget)}'),
                  selected: _budget == budget,
                  showCheckmark: false,
                  onSelected: _spinning
                      ? null
                      : (_) => _changeFilters(() => _budget = budget),
                ),
            ],
          ),
          _FilterSection(
            label: 'Cooking time',
            children: [
              FilterChip(
                avatar: const Icon(Icons.bolt, size: 18),
                label: const Text('Quick · $_quickMinutes min or less'),
                selected: _quickOnly,
                showCheckmark: false,
                onSelected: _spinning
                    ? null
                    : (on) => _changeFilters(() => _quickOnly = on),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
              child: Column(
                children: [
                  // Kept beside the button so it stays visible while the
                  // filters above are scrolled.
                  Text(
                    count == 0
                        ? 'No dishes match these filters. Try loosening them.'
                        : count == 1
                            ? '1 dish to choose from'
                            : '$count dishes to choose from',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: count == 0
                          ? theme.colorScheme.error
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _spinning || count == 0 ? null : _startSpin,
                      icon: const Icon(Icons.casino),
                      label: Text(_spinning
                          ? 'Picking…'
                          : _result == null
                              ? 'Spin'
                              : 'Spin again'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const TrayBar(),
          if (UlamScope.of(context).trayItemCount == 0)
            const SafeArea(top: false, child: SizedBox(height: 8)),
        ],
      ),
    );
  }
}

/// The big card that flashes dish names while spinning and shows the result.
class _Reel extends StatelessWidget {
  const _Reel({
    required this.dish,
    required this.spinning,
    required this.landed,
  });

  final Dish? dish;
  final bool spinning;
  final bool landed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final dish = this.dish;
    final color = dish?.category.color ?? scheme.primary;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      height: 300,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: Color.alphaBlend(color.withValues(alpha: 0.16), scheme.surface),
        border: Border.all(
          color: landed ? color : color.withValues(alpha: 0.3),
          width: landed ? 3 : 1.5,
        ),
      ),
      child: dish == null
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.rice_bowl, size: 72, color: scheme.primary),
                const SizedBox(height: 16),
                Text(
                  'Ano ang ulam natin?',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                Text(
                  'Set your filters below, then tap Spin.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            )
          : AnimatedSwitcher(
              duration: Duration(milliseconds: spinning ? 90 : 300),
              transitionBuilder: (child, animation) => SlideTransition(
                position: Tween(
                  begin: const Offset(0, 0.25),
                  end: Offset.zero,
                ).animate(animation),
                child: FadeTransition(opacity: animation, child: child),
              ),
              child: _ReelFace(
                // Each spin step gets its own key so the switcher animates.
                key: ValueKey('${dish.id}-$spinning-$landed'),
                dish: dish,
                landed: landed,
              ),
            ),
    );
  }
}

class _ReelFace extends StatelessWidget {
  const _ReelFace({super.key, required this.dish, required this.landed});

  final Dish dish;
  final bool landed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final color = dish.category.color;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (landed)
          Text(
            'Ulam natin ngayon',
            style: theme.textTheme.labelLarge?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.18),
            shape: BoxShape.circle,
          ),
          child: Icon(dish.category.icon, size: 52, color: color),
        ),
        const SizedBox(height: 16),
        Text(
          dish.name,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.headlineMedium
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Text(
          '${dish.category.name} · ${formatPeso(dish.price)} · '
          '${dish.cookMinutes} min',
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: scheme.onSurfaceVariant),
        ),
        if (landed) ...[
          const SizedBox(height: 12),
          Text(
            dish.description,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ],
    );
  }
}

class _ResultActions extends StatelessWidget {
  const _ResultActions({
    required this.dish,
    required this.onPick,
    required this.onAddToTray,
    required this.onDetails,
  });

  final Dish dish;
  final VoidCallback onPick;
  final VoidCallback onAddToTray;
  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onPick,
                icon: const Icon(Icons.check),
                label: const Text('Pick this ulam'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.tonalIcon(
                onPressed: onAddToTray,
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Add to tray'),
              ),
            ),
          ],
        ),
        TextButton.icon(
          onPressed: onDetails,
          icon: const Icon(Icons.info_outline, size: 18),
          label: Text('See ${dish.name} details'),
        ),
      ],
    );
  }
}

class _FilterSection extends StatelessWidget {
  const _FilterSection({required this.label, required this.children});

  final String label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.labelLarge
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 6),
          Wrap(spacing: 8, runSpacing: 8, children: children),
        ],
      ),
    );
  }
}
