import 'package:flutter/material.dart';

import '../models/dish.dart';
import '../screens/tray_screen.dart';
import '../state/ulam_state.dart';

/// Bottom bar summarizing the tray; hidden when the tray is empty.
class TrayBar extends StatelessWidget {
  const TrayBar({super.key});

  @override
  Widget build(BuildContext context) {
    final state = UlamScope.of(context);
    final count = state.trayItemCount;
    if (count == 0) return const SizedBox.shrink();

    final scheme = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context)
        .textTheme
        .titleMedium
        ?.copyWith(color: scheme.onPrimary);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
        child: Material(
          color: scheme.primary,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const TrayScreen()),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Icon(Icons.shopping_bag, color: scheme.onPrimary),
                  const SizedBox(width: 12),
                  Text('$count ${count == 1 ? 'item' : 'items'}',
                      style: textStyle),
                  const Spacer(),
                  Text('View tray · ${formatPeso(state.trayTotal)}',
                      style: textStyle),
                  const SizedBox(width: 4),
                  Icon(Icons.chevron_right, color: scheme.onPrimary),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
