import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ulam_picker/main.dart';

void main() {
  testWidgets('bottom nav switches between screens', (tester) async {
    await tester.pumpWidget(const UlamPickerApp());

    expect(find.byType(NavigationDestination), findsNWidgets(5));
    expect(find.text('Ano ang ulam natin?'), findsOneWidget);

    final tabs = {
      Icons.restaurant_menu_outlined: 'Adobong Manok',
      Icons.category_outlined: 'No categories yet',
      Icons.history_outlined: 'No history yet',
      Icons.favorite_border: 'No favorites yet',
    };
    for (final MapEntry(key: icon, value: message) in tabs.entries) {
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.byIcon(icon),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(message), findsOneWidget);
    }
  });

  testWidgets('quick access tile switches tab', (tester) async {
    await tester.pumpWidget(const UlamPickerApp());

    final tile = find.descendant(
      of: find.byType(Card),
      matching: find.text('History'),
    );
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(find.text('No history yet'), findsOneWidget);
  });

  testWidgets('gear icon on Home opens Settings', (tester) async {
    await tester.pumpWidget(const UlamPickerApp());

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Ulam Picker v1.0.0'), findsOneWidget);
  });
}
