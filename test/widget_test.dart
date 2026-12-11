import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ulam_picker/main.dart';

void main() {
  testWidgets('bottom nav switches between screens', (tester) async {
    await tester.pumpWidget(const UlamPickerApp());

    expect(find.byType(NavigationDestination), findsNWidgets(5));
    expect(find.text('Ano ang ulam natin?'), findsOneWidget);

    final tabs = {
      Icons.restaurant_menu_outlined: 'No dishes yet',
      Icons.category_outlined: 'Browse by category',
      Icons.history_outlined: 'No history yet',
      Icons.favorite_border: 'No favorites yet',
    };
    for (final MapEntry(key: icon, value: message) in tabs.entries) {
      await tester.tap(find.descendant(
        of: find.byType(NavigationBar),
        matching: find.byIcon(icon),
      ));
      await tester.pumpAndSettle();
      expect(find.text(message), findsOneWidget);
    }
  });

  testWidgets('browse a category, view a dish, pick it', (tester) async {
    await tester.pumpWidget(const UlamPickerApp());

    Future<void> tapTab(IconData icon) async {
      await tester.tap(find.descendant(
        of: find.byType(NavigationBar),
        matching: find.byIcon(icon),
      ));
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
    expect(find.text('Adobong Baboy'), findsOneWidget);

    // What the customer picked shows up in History.
    await tapTab(Icons.history_outlined);
    expect(find.text('No history yet'), findsNothing);
    expect(find.text('Adobong Baboy'), findsOneWidget);
  });

  testWidgets('add dishes to the tray and place a pickup order',
      (tester) async {
    await tester.pumpWidget(const UlamPickerApp());

    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.byIcon(Icons.category_outlined),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pork'));
    await tester.pumpAndSettle();

    // Two Adobong Baboy (₱120) from the list, one Sisig (₱140) from its page.
    await tester.tap(find.byTooltip('Add Adobong Baboy to tray'));
    await tester.pump();
    // The add button turns into a stepper once the dish is in the tray.
    await tester.tap(find.byTooltip('Add one Adobong Baboy'));
    await tester.pump();
    expect(find.text('View tray · ₱240'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Sisig'), 200,
        scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('Sisig'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to tray'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Tray'));
    await tester.pumpAndSettle();
    expect(find.text('Total (3 items)'), findsOneWidget);
    expect(find.text('₱380'), findsOneWidget);

    // A name is required.
    await tester.tap(find.textContaining('Place pickup order'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter a name'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Juan');
    await tester.tap(find.textContaining('Place pickup order'));
    await tester.pumpAndSettle();
    expect(find.text('Order #1001'), findsWidgets);
    expect(find.text('Salamat, Juan!'), findsOneWidget);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.byIcon(Icons.history_outlined),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Order #1001 · ₱380'), findsOneWidget);
  });

  testWidgets('search finds dishes by name or ingredient', (tester) async {
    await tester.pumpWidget(const UlamPickerApp());
    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.byIcon(Icons.category_outlined),
    ));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(SearchBar), 'coconut');
    await tester.pumpAndSettle();
    expect(find.text('2 dishes found'), findsOneWidget);
    expect(find.text('Laing'), findsOneWidget);
    expect(find.text('Browse by category'), findsNothing);

    await tester.enterText(find.byType(SearchBar), 'pizza');
    await tester.pumpAndSettle();
    expect(find.text('No dishes match "pizza"'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('Browse by category'), findsOneWidget);
  });

  testWidgets('Egg & Tofu and Noodles categories list their dishes',
      (tester) async {
    await tester.pumpWidget(const UlamPickerApp());
    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.byIcon(Icons.category_outlined),
    ));
    await tester.pumpAndSettle();

    for (final (category, dish) in [
      ('Egg & Tofu', 'Tortang Talong'),
      ('Noodles', 'Pancit Palabok'),
    ]) {
      await tester.scrollUntilVisible(find.text(category), 200,
          scrollable: find.byType(Scrollable).first);
      await tester.tap(find.text(category));
      await tester.pumpAndSettle();
      expect(find.text(dish), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('gear icon on Home opens Settings', (tester) async {
    await tester.pumpWidget(const UlamPickerApp());

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Ulam Picker v1.0.0'), findsOneWidget);
  });
}
