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
      Icons.category_outlined: 'Browse by category',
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

  testWidgets('browse a category, view a dish, pick it', (tester) async {
    await tester.pumpWidget(const UlamPickerApp());

    Future<void> tapTab(IconData icon) async {
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.byIcon(icon),
        ),
      );
      await tester.pumpAndSettle();
    }

    await tapTab(Icons.category_outlined);
    expect(find.text('Recently viewed'), findsNothing);

    await tester.tap(find.text('Pork'));
    await tester.pumpAndSettle();
    expect(find.text('Lechon Kawali'), findsOneWidget);

    await tester.tap(find.text('Adobong Baboy'));
    await tester.pumpAndSettle();
    expect(find.text('Ingredients'), findsOneWidget);

    await tester.tap(find.text('Pick this ulam'));
    await tester.pumpAndSettle();
    expect(find.text('Picked 1x'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    // What the customer browsed shows up on Categories.
    expect(find.text('Recently viewed'), findsOneWidget);
    expect(find.widgetWithText(ActionChip, 'Adobong Baboy'), findsOneWidget);

    // What the customer picked shows up in History.
    await tapTab(Icons.history_outlined);
    expect(find.text('No history yet'), findsNothing);
    expect(find.text('Adobong Baboy'), findsOneWidget);
  });

  testWidgets('gear icon on Home opens Settings', (tester) async {
    await tester.pumpWidget(const UlamPickerApp());

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Ulam Picker v1.0.0'), findsOneWidget);
  });
}
