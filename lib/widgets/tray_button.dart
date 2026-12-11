import 'package:flutter/material.dart';

import '../screens/tray_screen.dart';
import '../state/ulam_state.dart';

/// App bar button that opens the tray, with a badge for the item count.
class TrayButton extends StatelessWidget {
  const TrayButton({super.key});

  @override
  Widget build(BuildContext context) {
    final count = UlamScope.of(context).trayItemCount;
    return IconButton(
      tooltip: 'Tray',
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const TrayScreen()),
      ),
      icon: Badge(
        isLabelVisible: count > 0,
        label: Text('$count'),
        child: const Icon(Icons.shopping_bag_outlined),
      ),
    );
  }
}

/// Confirms a dish was added to the tray, with a link to the tray.
void showAddedToTray(BuildContext context, String dishName) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text('Added $dishName to your tray'),
      action: SnackBarAction(
        label: 'View tray',
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const TrayScreen()),
        ),
      ),
    ));
}
