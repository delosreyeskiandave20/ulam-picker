import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ulam_picker/main.dart';

void main() {
  testWidgets('bottom nav switches between screens', (tester) async {
    await tester.pumpWidget(const UlamPickerApp());

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Ano ang ulam natin?'), findsOneWidget);

    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();
    expect(find.text('No favorites yet'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.restaurant_menu_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Adobo'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Ulam Picker v1.0.0'), findsOneWidget);
  });
}
